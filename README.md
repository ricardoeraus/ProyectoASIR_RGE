# Portal de Mantenimiento Ferroviario LAV — Proyecto ASIR

* **Autor**: Ricardo González Eraus  
* **Ciclo**: Administración de Sistemas Informáticos en Red (ASIR)

## Descripción

Infraestructura desplegada sobre Ubuntu Server que integra un gestor (GLPI) con un portal web diseñado para generar informes de actuación conectado mediante su API REST.  
El acceso está protegido mediante VPN de WireGuard, DNS interno con dnsmasq, servidor web de Apache2 sobre HTTPS y cortafuegos nativo UFW.

## Estructura del Repositorio

**config-servidor:** Archivos de configuración de Apache2, Cron, Dnsmasq, MariaDB, PHP, UFW y WireGuard.

**portal:** Código php e imagen de fondo del portal web.

## Archivos excluidos por seguridad

Certificados SSL y claves privadas.

El backup completo de la base de datos se ha excluido para no exponer las contraseñas ni los tokens activos de la API.
