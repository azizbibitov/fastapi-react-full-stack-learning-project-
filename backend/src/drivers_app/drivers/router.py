"""`/api/v1/drivers`: list, create, update, delete."""
from typing import Annotated

from fastapi import APIRouter, Depends, status
from sqlmodel import Session

from drivers_app.db import get_session
from drivers_app.drivers.models import Driver
from drivers_app.drivers.schemas import DriverCreate, DriverResponse, DriverUpdate
from drivers_app.drivers.utils import create_driver, delete_driver, get_driver, list_drivers, update_driver

router = APIRouter(prefix="/drivers", tags=["Drivers"])

SessionDep = Annotated[Session, Depends(get_session)]


@router.get("", response_model=list[DriverResponse])
def get_drivers(session: SessionDep) -> list[Driver]:
    return list_drivers(session)


@router.post("", response_model=DriverResponse, status_code=status.HTTP_201_CREATED)
def post_driver(body: DriverCreate, session: SessionDep) -> Driver:
    return create_driver(session, body)


@router.patch("/{driver_id}", response_model=DriverResponse)
def patch_driver(driver_id: int, body: DriverUpdate, session: SessionDep) -> Driver:
    driver = get_driver(session, driver_id)
    return update_driver(session, driver, body)


@router.delete("/{driver_id}", status_code=status.HTTP_204_NO_CONTENT)
def remove_driver(driver_id: int, session: SessionDep) -> None:
    return delete_driver(session, get_driver(session, driver_id))
