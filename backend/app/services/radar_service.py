"""Radar feed service.

This curated feed is explicitly marked as demo data. Real source ingestion
must replace it before the app is presented as showing live market data.
"""
from datetime import datetime, timezone

from app.models.opportunity import RadarItem


def get_today_opportunities() -> list[RadarItem]:
    observed = datetime.now(timezone.utc)
    return [
        RadarItem(
            id="demo-001",
            title="Ultimate Spider-Man",
            issue="#12",
            publisher="Marvel",
            artist="Marco Checchetto",
            cover_type="Portada principal",
            store="Tienda de ejemplo",
            price=None,
            currency="USD",
            availability="Sin verificar",
            status="Ejemplo de ficha",
            release_date=None,
            source_name="Datos de demostración",
            source_url=None,
            observed_at=observed,
            updated_at=None,
            change_type="alta_demo",
            summary="Registro de demostración. No representa disponibilidad ni precio real.",
            is_demo=True,
        ),
        RadarItem(
            id="demo-002",
            title="Transformers",
            issue="#21",
            publisher="Skybound / Image",
            artist="Daniel Warren Johnson",
            cover_type="Edición de ejemplo",
            store="Tienda de ejemplo",
            availability="Sin verificar",
            status="Ejemplo de ficha",
            source_name="Datos de demostración",
            observed_at=observed,
            change_type="alta_demo",
            summary="Registro de demostración para validar la interfaz y el contrato de datos.",
            is_demo=True,
        ),
    ]
