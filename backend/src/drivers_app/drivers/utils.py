"""Driver logic. Logic lives here; the router only wires HTTP to it."""
from sqlmodel import Session, col, select

from drivers_app.drivers.models import Driver
from drivers_app.drivers.schemas import DriverCreate, DriverUpdate
from drivers_app.responses import R


def list_drivers(session: Session) -> list[Driver]:
    return list(session.exec(select(Driver).order_by(col(Driver.id))))


def get_driver(session: Session, driver_id: int) -> Driver:
    driver = session.get(Driver, driver_id)
    if driver is None:
        raise R.Drivers.DRIVER_NOT_FOUND()
    return driver


def create_driver(session: Session, body: DriverCreate) -> Driver:
    driver = Driver(name=body.name, phone=body.phone)
    session.add(driver)
    session.commit()
    session.refresh(driver)
    return driver


def update_driver(session: Session, driver: Driver, body: DriverUpdate) -> Driver:
    # exclude_unset: a field the client did not send stays as it is.
    for field, value in body.model_dump(exclude_unset=True, exclude_none=True).items():
        setattr(driver, field, value)
    session.add(driver)
    session.commit()
    session.refresh(driver)
    return driver


def delete_driver(session: Session, driver: Driver) -> None:
    session.delete(driver)
    session.commit()
