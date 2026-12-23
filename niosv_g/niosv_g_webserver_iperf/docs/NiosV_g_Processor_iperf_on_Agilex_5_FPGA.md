# Nios V/g Webserver System Example Design
 
This design demonstrates the Webserver application on a Nios V/g processor using the Triple Speed Ethernet IP for the Agilex 5 FPGA and SoC E-Series Premium Development Kit (ES) board.
 
## Description
 
The System Example Design demonstrates Webserver application. The Nios V/g acts as the core and a HTTP Server is running on it. The Triple Speed Ethernet (TSE) IP is configured in RGMII mode and connectes to the onboard Marvell 88E1512 PHY via RGMII interface.
 
The design has 2 MSGDMA IPs configured in Memory Mapped to Stream (MM2S) mode for Transmission and Stream to Memory Mapped (S2MM) mode for Reception.
 
To test the application, connect the RGMII Interface of the Agilex 5  FPGA board to the Link Partner using RJ-45 cable.
 
Ensure that the IP addresses are modified accordingly in the application code under the following location - sw/app_freertos/main.c
 
This design is created on the Quartus Visual Designer Studio. Fore more Information please visit here [Visual Designer Studio](https://www.altera.com/products/development-tools/visual-designer-studio).
 
 
![image](https://github.com/altera-fpga/agilex5-ed-niosv/blob/rel/26.3.1/niosv_g/niosv_g_webserver/img/web_server_block_diagram.png)
 
 
## Link Partner settings
 
1. Set the following setting on the interface of the link partner
 
    Speed- 1000 Mbps
 
    Duplex- Full
 
    Auto-Negotiation- On
 
command: ethtool -s <interface_name> speed 1000 duplex full autoneg on

## TPG Configuration

The files under ready_to_test folder have the following configuration:

    a. Frame width: 1280 
    b. Frame height: 720
    c. FPS for clock pattern: 60fps
    d. Bits per colour sample: 8
    e. Pixels in parallel: 1

Note: The sources to modify the above configurations are available under sw/app_freertos/ folder.
Any change in the IP address or resolution of the HTTP Server, ensure the same configurations are modified on the HTML code for the HTTP Client to ensure correct results. 


## Project Details
 
- **Title**: Nios V/g Webserver System Example Design
- **Source**: Github
- **Design Support**: CTH
- **Family**: Agilex 5
- **Quartus Version**: 26.3.1
- **Development Kit**: Agilex 5 FPGA E-Series 065B Premium Development Kit DK-A5E065BB32AES1
- **Device Part**: A5ED065BB32AE6SR0
- **Design Package**: agilex5_niosv_g_webserver.zip
- **Category**: Networking
- **URL**: https://github.com/altera-fpga/agilex5-ed-niosv/blob/rel/26.3.1/niosv_g/niosv_g_webserver
- **download URL**: https://github.com/altera-fpga/agilex5-ed-niosv/releases/download/26.3.1/agilex5_niosv_g_webserver.zip
 
## Documentation
 
- **Title**: Design Document 
**URL**: https://github.com/altera-fpga/agilex5-ed-niosv/blob/rel/26.3.1/niosv_g/niosv_g_webserver/docs/NiosV_g_Processor_Webserver_on_Agilex_5_FPGA.md
 
 
# Getting Started
 
Vendor: Altera
1. Directory structure
2. Using existing files (sof and elf) to run on hardware
3. Building the design from scratch
 
    a.	Required directory structure
 
    b.	Use of build_sof.py to compile the design
 
    c.	Steps to create the bsp and build software sources
 
    d.  Hardware Validation
 
 
### 1. Directory Structure:
 
The directory structure is explained below:
 
- hw- necessary hardware files (.qpf, .qsf, .sv, .v, .ip) of the design
 
- sw- This folder contains software application files
 
- scripts- This folder consists of scripts to build the design
 
 
### 2. Using existing files to run the design on hardware
 
- The sof and elf files required to run the design can be found in "ready_to_test" folder
 
- Refer the Hardware validation section (3.d) for the steps  
 
 
### 3. Building the design from scratch
 
The steps to build the project from scratch are mentioned below:
 
a. Required directory structure
- The top-level project folder should have directory structure as mentioned in Section 1 (Directory Structure).
 
b. Using build_sof.py to compile the design
- Invoke the quartus_py shell in the terminal
 
- Run the following command in the terminal from top level project directory:
```
cd sources
quartus_py ./scripts/build_sof.py
```
- The quartus tool will compile the design and generate the output files
 
c. Creating the bsp, build software sources and download elf
- To create software app, run the following commands in the terminal:
   
- Clean the app build project before regenerating elf.

- Make sure you are inside the Nios V shell before running the following commands.
 
```     
niosv-shell
niosv-bsp --create --system=./hw/src/vds/qsys_top/qsys_top.vds --quartus-project=hw/top.qpf --type=freertos --cmd="enable_sw_package altera_freertos_tcpip" sw/bsp_freertos/settings.bsp --script=./sw/bsp_settings.tcl
```
To obtain suitable performance and seamless connection, modify below changes in **sw/bsp_freertos/FreeRTOS_TCP_IP/source/include/FreeRTOSIPConfig.h** file

```
#define ipconfigTCP_RX_BUFFER_LENGTH                   ( 0x800 )

#define ipconfigTCP_TX_BUFFER_LENGTH                   ( 0x20000 )
```

Follow the below procedure after done the changes
```
niosv-app --bsp-dir=sw/bsp_freertos --app-dir=sw/app_freertos --srcs=sw/app_freertos/main.c,sw/app_freertos/msgdma_driver.c,sw/app_freertos/tse_driver.c,sw/app_freertos/NetworkInterface.c,sw/app_freertos/tpg_controller.c,sw/app_freertos/http_Server.c
cmake -S ./sw/app_freertos -B sw/app_freertos/build_release -DCMAKE_BUILD_TYPE=Release
make -C sw/app_freertos/build_release
```

Note: The software can be compiled using the Ashling Visual Studio Code Extension for Altera FPGAs
 
For information on the build process, please refer to the following document- [Ashling VSCode Extension](https://docs.altera.com/r/docs/730783/current/ashling-riscfree-integrated-development-environment-ide-for-altera-fpgas-user-guide/1.-about-this-document)
 
d. Hardware Validation
- Follow the steps mentioned below to program the sof and then download the elf file on the board
```        
quartus_pgm --cable=1 -m jtag -o 'p;ready_to_test/top.sof'
``` 
- Reduce the JTAG clock frequency to 6MHz before programming the application .elf file on the board.
```
jtagconfig --setparam 1 JtagClock 6M
```
- Toggle the In-System-Sources and Probe (ISSP) IP to initialize PHY and set it to 1000M.
```
quartus_stp -t ready_to_test/toggle_issp.tcl
```
- Download the elf file on the board 
```    
niosv-download -g -r ready_to_test/release/app_freertos.elf -c 1
``` 
- Verify the output on the terminal by using the following command in the terminal:
``` 
juart-terminal -d 1 -c 1 -i 0 
```

## Steps to run the application:

Once the application binaries are downloaded (See section 3.d for the steps), follow the steps below to start the HTTP client on the link partner:
	1. Invoke the HTML code (present under ready_to_test folder of the repository) in browser on the link partner
		Ex: google-chrome http_client.html
	Note: If you are using any other browser, please use the respective browser command to invoke the HTML page
    
	2. Click Connect on the Client Web Page. Observe the HTTP Link going ON from OFF.
	3. Choose the pattern you want to generate and click on Capture button. View the generated pattern on the Image Output window of the Web client.
	4. For continuous capture of the pattern (Clock Pattern), Click on Start Capture and observe the clock pattern running continuously.
    5. To close the connection, click on Disconnect button.

