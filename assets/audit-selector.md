# Audit selector (present at the start of every new audit)

Use native multi-select controls where the host supports them; otherwise show
this numbered menu. Do not start investigating until the user confirms.

```text
╔══════════════════════════════════════════════════════════╗
║              PROJECT COUNSEL — AUDIT SELECTOR            ║
╚══════════════════════════════════════════════════════════╝

Choose what to examine. No audit starts until you confirm.

[1] FULL PROJECT AUDIT
    Examine every applicable dimension of the discovered product.

[2] SELECT SPECIFIC AUDIT AREAS  (multi-select, or type category numbers)
    Commands: select-all <category> | clear | back | confirm

    Product & Business
      [ ] Product functionality   [ ] Business logic   [ ] Feature completeness
      [ ] User workflows          [ ] Product readiness
    UI & UX
      [ ] Visual design  [ ] UX  [ ] Usability  [ ] Design systems
      [ ] Frontend       [ ] Responsive design  [ ] Accessibility
      [ ] Navigation and interactions
    Engineering
      [ ] Architecture  [ ] Code quality  [ ] Backend  [ ] APIs
      [ ] Database      [ ] Security      [ ] Reliability  [ ] Testing
      [ ] Performance   [ ] Scalability
    Platforms
      [ ] Windows  [ ] Linux  [ ] macOS  [ ] Android  [ ] iOS
      [ ] Cross-platform  [ ] Hardware/embedded  [ ] Packaging and installation
    Infrastructure
      [ ] Hosting  [ ] Servers  [ ] Cloud  [ ] Networking  [ ] Containers
      [ ] CI/CD    [ ] Deployment  [ ] Monitoring  [ ] Disaster recovery
    SEO & Growth
      [ ] Technical SEO  [ ] On-page SEO  [ ] Content SEO  [ ] Local SEO
      [ ] International SEO  [ ] E-commerce SEO  [ ] AEO  [ ] GEO
      [ ] AI discoverability  [ ] Voice search  [ ] ASO
      [ ] Social discoverability  [ ] CRO  [ ] Analytics
    Maintenance & Updates
      [ ] Outdated dependencies  [ ] Packages and libraries  [ ] Frameworks
      [ ] SDKs  [ ] Runtimes  [ ] Compilers  [ ] Dev tools
      [ ] Coding-agent skills  [ ] Plugins  [ ] Extensions  [ ] MCP servers
      [ ] Docker images  [ ] CI/CD dependencies  [ ] Infrastructure components
      [ ] Deprecated technologies  [ ] Security updates  [ ] Full update assessment
    Other
      [ ] Documentation  [ ] Developer experience  [ ] Localization
      [ ] Privacy  [ ] Licensing  [ ] Compliance  [ ] Custom assessment

Selected areas: 0

Optional custom objective (not required): ______________________________

[confirm] Begin audit of selected areas.
```

On confirmation, echo the selected count, write the Scope Ledger, then proceed.
Full Project Audit is an explicit option, never the default. Do not require a
custom objective. Excluded areas are reported as Out of Scope, never scored 0.
