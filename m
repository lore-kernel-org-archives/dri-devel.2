Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC20F606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gw+TLmMm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D90B10EB7A;
	Mon, 14 Dec 2026 17:52:38 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3D8010EB7A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:52:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9A9BBC0A2BB;
 Mon, 14 Dec 2026 17:52:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3855460223;
 Mon, 14 Dec 2026 17:52:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3FCCA103C1ACA; Mon, 14 Dec 2026 18:52:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797270743; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=I1HfUAK7SfpZ3HNFJm5a/3Prr59AiKjOUapO4xox6QM=;
 b=gw+TLmMm9A6+CIl7tsZSBCOml2r7/L6U3PVQDQTnQLfF7O3h5yWYxbmX45kjFeI/lQ1+UC
 AhmYa0MBcOQJVEQbIiblT81cFFVgM95ETJWrcMX5a9ayMRUdwyhVW8qHsfpEfvDin2BO97
 xmsBGNJFCN2M6HS+1pCGFRHsg7IODPGjrQGxZ4EDMAMAfGQ5dM1UThHAlYh6F2ZL0cKF/e
 7RwhW59EjwPkoP/K2boJjlw7hS5BIwACiBcpleo7ECgLygHiC3ZH58k4zFaXOBPqREFnGt
 iTumiFVtSd0X2mSqYZ0Px/VmWWrvQQ6EwAkeXiVpi3U1svLLkU6XZLC5knLiJA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v18 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI
 DSI to HDMI driver
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sunyun Yang <syyang@lontium.com>
In-Reply-To: <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
Date: Mon, 14 Dec 2026 18:52:12 +0100
Message-Id: <179727073298.265576.18304638759878635869.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > Hello,
> >
> > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > >
> > > The driver supports:
> > > - EDID read and mode filtering via custom MCU command protocol
> > > - HPD detection and interrupt handling
> > > - HDMI audio output via I2S
> > > - Firmware upgrade via sysfs
> > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > >
> > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >
> > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > new file mode 100644
> > > index 000000000000..8700933ba0f0
> > > --- /dev/null
> > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > @@ -0,0 +1,10 @@
> > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > > +Date:		July 2026
> > > +KernelVersion:	7.3
> >
> > This should be 7.5 now.
> Will be fixed in v19
> >
> > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > +Description:
> > > +		Read: Returns the current firmware version loaded on the
> > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > > +
> > > +		Write: Triggers a firmware upgrade of the chip using the
> > > +		firmware file loaded via the firmware loader.
> >
> > Other then debugging, what is the use case for triggering a firmware
> > upgrade? It seems to creates lots of complications in the code and exposes
> > and race conditions (see sashiko-reported issues). Maybe starting with a
> > simpler driver which loads only at probe time would help reviewing.
> >
> > In case that was discussed previously: sorry, I didn't find the discussion
> > after a quick look at the (many!) previous iterations, can you point me to
> > the exact thread?
> The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> firmware post-deployment (e.g. via a distro package shipping a new .bin file).

Sorry about the delay, but I'm still not sure about the use case.

Can't the probe function just get the firmware from /lib/firmware as usual
and send it to the device, at probe time, before the device starts being
used?

The distros do take care of upgrading the linux-firmware packages.

What am I missing here?

Luca

