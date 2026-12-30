Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E38C606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:29:21 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCA5410E827;
	Wed, 30 Dec 2026 10:29:20 +0000 (UTC)
X-Greylist: delayed 329 seconds by postgrey-1.36 at gabe;
 Wed, 30 Dec 2026 10:29:18 UTC
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0184610E827
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:29:18 +0000 (UTC)
X-QQ-mid: zesmtpip3t1798626186td39aec00
X-QQ-Originating-IP: 2MTSkyP0f8hh72PwTlXSiZKKrEqNeAb/YAzK7Ta0NY0=
Received: from [192.168.30.32] ( [localhost]) by bizesmtp.qq.com (ESMTP) with 
 id ; Wed, 30 Dec 2026 18:22:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2635535058650642086
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH 0/5] arm64: dts: qcom: Add support for Radxa DragonStation
 6
Date: Wed, 30 Dec 2026 18:22:53 +0800
Message-Id: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOy07DMBBFfyXymkG24/gRIcR/oC7s8ZgakUfjJ
 ESq+u+kLWLBBrE80p1z5swKTZkKa6szm2jNJQ/9DuKhYnj0/RtBjjszyaUWsuYQFIzFWA1xLqB
 IKsWTJZ0C20/GiVLebrrXw53LEt4J56vjezHRadk7833GOirF3zpt9fSTKWil5dsII2aC0+6FV
 QAHK5MPOrgkrX6ZfNz8Iw7d81X9hyh9+HmmHuIn1rBKECBdUugsJRTqfy6/xDyMEY7kx+tfAry
 WHFNoDJr0yxV8Idihy3NbmRQMF6StRi9r12AQTntlai2Mcq5pTOTUaGSHy+ULtgrd2p0BAAA=
X-Change-ID: 20261230-b4-ps786-dts-4e2440f8e6fb
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3039; i=sophon@radxa.com;
 h=from:subject:message-id; bh=vF6OQOBoNwIm7cNGwLTQ6m+5eNnnYc5ZkxJwEAFIXs8=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt5seXDwudXnZ6cXcscc5DavnTrt3ZrnMT/ZEc9m67
 dP4LZtrOkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEzkiAQjw+c0Aa+5q6SN3unw
 ZRrKvkxdqJz54/7E24kHLAQ57d+XMDL8T5RZIHWpa1bXd/efmybmOwSVid3xyspdv/aTnZxS0xk
 vPgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OTk+5xpf9e9vWUbFSXSU3my6c8d/wiAPkP09A6RB9lB0dkwMldL2uz7/
 eH7ZQxDFr6oiJKQuT1fCYphrkbvNi6Z2+h19Fb8xFvd/rz4JSavIxQZcRTNc9tSaRtoUqQr
 W97BwtRzjEvk+p0TtSGA4eGunEO0JWxE0FzQ1fO3xCLz2WFMADxNIsPihrLwyqEPr2AcCN1
 jiLtoxocqRwoLTUWFlcORUJAr0+s/Zw4hJ+zUX++RR9m7Gx1VaL6UtnXOE339Zbqyo+BGme
 tvUcQ14EGxIaKK2TK356qS3FqVncEjsuDFCkBZ8zeBnKqO2JUe6YyjfTCFdthpxN9Ff7riE
 T0g4Btnlu0yg13IgAj/I//12pZDwtzdXSlpGlHO/QYEWCOTvEM5BcYr5PEyig8Un4aXgMq1
 9ltz62ReTFSnEIVrgpJcep6GJQKEJ6lEk8nUBvDtf8Eux/UtcpvLFEiFdqT1aRQZ05HuA7t
 oKNCJV3BfrGmN4h1Ix9wC0+Y9pI2EdBqlzI9Ht29Gsn0U96UeHZIxQHHudMauMll2PbGMtn
 X7Ocd+lJIDcIbV2V72wJs6LbGP7ju/f4/wgsvtfG6DP2h/a82ZGBMFybR8B5hKZO2TJAUkM
 3x28nPgFXnf3VfTdhzB/8wxWRh19l0xdm2I/bE9deCfRD1lpWAEkp3mDaOPcot9LU+lepJu
 GmKs7X72HnJ5FfyvXyPBMLqYweHfEmSV4oiKFuFQhQH+KLBe3/TMtFg6JaV5+BD+XpelD8O
 x4sbgdsEJMfoVwDe29i/7CsDV6SUe96RpPFkpmlZIixv1PGaE+JTYmQ+f53aboCHvPNqs4q
 S1Z4caQ/MCbudkccdagYht/ticD4fCLvB6CfBRaJR1lBhjqyzmdAITsL5yiD7KO2FtfR0MO
 /5oR/qbh+XQQuHbFER9d+ml2B43fwzLYH0cr2xZolgkIY5cY4c6qH3bby6Sznqgx2Jf8Ga5
 7TpV6TeD3/kM6rzXTrlKO5EHb4hgaDpAZpg62A53HynqtiRVtPYojtGpSX5hH9cEfSmu0Ji
 WUC59uRGOFsMZGWoclu6/mG8NmruTdrPMGXLrc6jen88FbWHtYoxcFvBeQx3l3FKlEHhBEh
 MrnKo5jucuY
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Radxa DragonStation 6 (PS786) [1] is an all-flash NAS designed
for network storage and local AI workloads. It has six M.2 slots for
NVMe SSDs and two 10GbE ports.

The system combines an SC8280XP-based rCore-Q8280 module (RM782) [2]
with the RC786 carrier. This series describes them separately so other
carriers can reuse the module description.

Two TC9563 PCIe switches provide four of the six M.2 slots. This
series uses the existing PCIe switch support. The integrated dual 10GbE
Ethernet controllers are outside its scope.

The CH7218A on the HDMI path needs power for HPD before the first
modeset. The bridge change can go through the DRM tree independently.
The QSEECOM entry enables EFI variable access on the module.

The DTS patches depend on the SC8280XP PCIe QREF series [3], the USB
controller conversion [4] and the Audio PD remote heap reservation [5].

With a monitor connected at boot, next-20261229 also needs the MSM
DisplayPort fix [6] to read the EDID. With that fix, HDMI ran at
3840x2160 at 60 Hz and recovered across DPMS off/on cycles.

[1] https://radxa.com/blog/DragonStation-and-DragonBay-AI-NAS-Systems/
[2] https://radxa.com/products/rcore/rcore-q8280
[3] https://lore.kernel.org/r/20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com
[4] https://lore.kernel.org/r/20261230-sc8280xp-flatten-dwc3-v2-1-29f4c98efc14@radxa.com
[5] https://lore.kernel.org/r/20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com
[6] https://lore.kernel.org/r/20261210-msm-dp-prebootfix-v1-1-e41513b19782@oss.qualcomm.com

---
Songjun Li (2):
      arm64: dts: qcom: add the Radxa rCore-Q8280 module
      arm64: dts: qcom: add Radxa DragonStation 6

Xilin Wu (3):
      dt-bindings: arm: qcom: add Radxa DragonStation 6
      drm/bridge: simple-bridge: keep CH7218A powered for HPD
      firmware: qcom: scm: Allow QSEECOM on Radxa rCore-Q8280

 Documentation/devicetree/bindings/arm/qcom.yaml    |    5 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/sc8280xp-radxa-dragonstation-6.dts    | 1454 ++++++++++++++++++++
 .../boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi  |  725 ++++++++++
 drivers/firmware/qcom/qcom_scm.c                   |    1 +
 drivers/gpu/drm/bridge/simple-bridge.c             |  114 +-
 6 files changed, 2298 insertions(+), 3 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-b4-ps786-dts-4e2440f8e6fb
prerequisite-message-id: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
prerequisite-patch-id: 693302682a8f23631b9f2af8a7ee96a66b141be7
prerequisite-patch-id: bfa91a2e53da909cb51a49757b6cc756417b449d
prerequisite-message-id: <20261230-sc8280xp-flatten-dwc3-v2-1-29f4c98efc14@radxa.com>
prerequisite-patch-id: c9ec5852c9d63a3187b800bc2ecf18b3bb60990c
prerequisite-message-id: <20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com>
prerequisite-patch-id: 16194a569ad62ac5645b29a64087cc4e46e1dc93

Best regards,
--  
Xilin Wu <sophon@radxa.com>

