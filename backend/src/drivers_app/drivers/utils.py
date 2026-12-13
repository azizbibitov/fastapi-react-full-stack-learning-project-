"""Driver logic. As in Plata, logic lives here; the router only wires HTTP to it."""
from fastapi import HTTPException, status
from sqlmodel import Session, col, select

from drivers_app.drivers.models import Driver
from drivers_app.drivers.schemas import DriverCreate, DriverUpdate


def list_drivers(session: Session) -> list[Driver]:
    return list(session.exec(select(Driver).order_by(col(Driver.id))))


def get_driver(session: Session, driver_id: int) -> Driver:
    driver = session.get(Driver, driver_id)
    if driver is None:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Driver not found.")
    return driver


def create_driver(session: Session, body: DriverCreate) -> Driver:
    driver = Driver(name=body.name, phone=body.phone)
    session.add(driver)
    session.commit()
    session.refresh(driver)
    return driver


def update_driver(session: Session, driver: Driver, body: DriverUpdate) -> Driver:
    driver.status = body.status
    session.add(driver)
    session.commit()
    session.refresh(driver)
    return driver


def delete_driver(session: Session, driver: Driver) -> None:
    session.delete(driver)
    session.commit()
