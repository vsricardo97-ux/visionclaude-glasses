# El cerebro en Windows (sin Mac)

El servidor del canal es Bun + TypeScript y el repo solo trae guías para Mac y Linux. Estos dos scripts hacen lo mismo que `setup.sh` y `start.sh` en Windows. **Sin probar en Windows** (escritos el 12/12/2026 desde la nube).

1. Instala [Bun](https://bun.sh) y [Claude Code](https://claude.com/claude-code), y entra en Claude Code con tu cuenta.
2. En PowerShell, en la raíz del repo: `powershell -ExecutionPolicy Bypass -File windows\setup-windows.ps1`
3. `powershell -ExecutionPolicy Bypass -File windows\start-windows.ps1`. Acepta el aviso del canal de desarrollo. Si Windows pregunta por el cortafuegos, permite Bun en la red privada.
4. Panel: http://localhost:18790 (muestra la IP y el token).
5. Fuera de casa: instala [Tailscale](https://tailscale.com) en el portátil y en el iPhone y usa el nombre `.ts.net` como «Away Host» en la app.

El portátil tiene que estar encendido, despierto y con esa ventana abierta. En Windows: Configuración > Sistema > Inicio/apagado y suspensión > Nunca (con corriente).

Seguridad: la sesión solo tiene permitido responder. No uses permisos sin límites: quien tenga el token o hable cerca de las gafas podría dar órdenes.
