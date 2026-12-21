Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A3D606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DXL5VDd6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F38A10E512;
	Mon, 21 Dec 2026 07:29:22 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4BB110E512
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:29:15 +0000 (UTC)
Received: from killaraus.ideasonboard.com
 (2001-14ba-7086-3000--a06.rev.dnainternet.fi [IPv6:2001:14ba:7086:3000::a06])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 100F1228;
 Mon, 21 Dec 2026 08:26:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797837981;
 bh=bJhUGzBcPzprTDxHN+SU3L/cOZeigvznHgSPLD43L/8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=DXL5VDd6P4DtuN6CafJSnc1Wfm1B2L9XBSyZZjHvX1dHbQwLcwsUxqiV4Jq6oRIgf
 GiOCdDFZkibRXx/u6QO2DMg9ou1sUe0Z2EAiBHenF2k6U48jM30DUkbqMCUO4+ToqL
 QfJDevlxC0uxg22ZTaEH/uYkSZeFWKazL2/FLKyY=
Date: Mon, 21 Dec 2026 09:29:12 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
 Jessica Zhang <jesszhan0024@gmail.com>, Sunyun Yang <syyang@lontium.com>
Subject: Re: [PATCH v18 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI
 to HDMI driver
Message-ID: <20261221072912.GB1281875@killaraus.ideasonboard.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
 <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
 <DNO20P0VA1LP.14C4PVJCLAZU7@bootlin.com>
 <20261218181820.GB1102805@killaraus.ideasonboard.com>
 <ayjTWLRAvvr/Xyc7@hu-mdsor-hyd.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayjTWLRAvvr/Xyc7@hu-mdsor-hyd.qualcomm.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:50:56PM +0530, Mohit Dsor wrote:
> On Fri, Dec 18, 2026 at 08:18:20PM +0200, Laurent Pinchart wrote:
> > On Fri, Dec 18, 2026 at 07:02:09PM +0100, Luca Ceresoli wrote:
> > > On Fri Dec 18, 2026 at 8:03 AM CET, Mohit Dsor wrote:
> > > > On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
> > > >> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> > > >> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > > >> > > Hello,
> > > >> > >
> > > >> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > > >> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > > >> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > > >> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > > >> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > > >> > > >
> > > >> > > > The driver supports:
> > > >> > > > - EDID read and mode filtering via custom MCU command protocol
> > > >> > > > - HPD detection and interrupt handling
> > > >> > > > - HDMI audio output via I2S
> > > >> > > > - Firmware upgrade via sysfs
> > > >> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > > >> > > >
> > > >> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > > >> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > >> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > >> > > >
> > > >> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > >> > > > new file mode 100644
> > > >> > > > index 000000000000..8700933ba0f0
> > > >> > > > --- /dev/null
> > > >> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > >> > > > @@ -0,0 +1,10 @@
> > > >> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > > >> > > > +Date:		July 2026
> > > >> > > > +KernelVersion:	7.3
> > > >> > >
> > > >> > > This should be 7.5 now.
> > > >> > Will be fixed in v19
> > > >> > >
> > > >> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > >> > > > +Description:
> > > >> > > > +		Read: Returns the current firmware version loaded on the
> > > >> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > > >> > > > +
> > > >> > > > +		Write: Triggers a firmware upgrade of the chip using the
> > > >> > > > +		firmware file loaded via the firmware loader.
> > > >> > >
> > > >> > > Other then debugging, what is the use case for triggering a firmware
> > > >> > > upgrade? It seems to creates lots of complications in the code and exposes
> > > >> > > and race conditions (see sashiko-reported issues). Maybe starting with a
> > > >> > > simpler driver which loads only at probe time would help reviewing.
> > > >> > >
> > > >> > > In case that was discussed previously: sorry, I didn't find the discussion
> > > >> > > after a quick look at the (many!) previous iterations, can you point me to
> > > >> > > the exact thread?
> > > >> > The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> > > >> > firmware post-deployment (e.g. via a distro package shipping a new .bin file).
> > > >>
> > > >> Sorry about the delay, but I'm still not sure about the use case.
> > > >>
> > > >> Can't the probe function just get the firmware from /lib/firmware as usual
> > > >> and send it to the device, at probe time, before the device starts being
> > > >> used?
> > > >>
> > > >> The distros do take care of upgrading the linux-firmware packages.
> > > >>
> > > >> What am I missing here?
> > > > The LT9611C MCU has internal flash memory — the firmware is written permanently into the chip's onboard flash, not loaded to
> > > > RAM at each boot. So request_firmware() here is not the typical "load firmware before device is used" pattern — it's a
> > > > flash-write operation.
> > > >
> > > > At probe, the driver checks the version stored in the chip's flash:
> > > > - If version == 0 (factory-blank flash), it provisions the chip from the file in /lib/firmware.
> > > > - If version != 0, the chip is already running firmware and there's no need to reflash — doing so unconditionally would add
> > > >   significant probe latency and risk disrupting an already-functional chip.
> > > >
> > > > The sysfs firmware attribute exists for the upgrade-after-provision case: when a distro ships a newer linux-firmware package
> > > > with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash via the sysfs attribute. The driver intentionally
> > > > does not auto-upgrade at probe because comparing file version vs chip version would add I2C reads and complicate error
> > > > handling, with the upgrade being a disruptive flash-erase/write cycle.
> > 
> > Isn't this reinventing the wheel ? There's a firmware upload API,
> > firmware_upload_register(), that creates sysfs attributes and exposes a
> > standardized API to upload firmware in permanent storage. Is there a
> > reason you can't use it ?
>
> The firmware_upload_register() API is designed for cases where userspace provides raw firmware bytes through sysfs.

Why is that a bad idea ? Unless there's a very compeling reason not to,
following standard interfaces is usually better.

> This
>   driver takes a different approach: firmware lives in the standard linux-firmware package and is loaded via
>   request_firmware(), the same mechanism used for every other kernel-managed firmware. The sysfs attribute here is a simple
>   trigger to re-run the same load-and-flash logic as probe time, without requiring any userspace tooling beyond having the
>   linux-firmware package installed.
> 
> > > I see, thanks for the clarification. I'm not sure I have read it in the
> > > commit message, ,so maybe it's worth a mention.
> > > 
> > > I took note of your v20 to review it.

-- 
Regards,

Laurent Pinchart
