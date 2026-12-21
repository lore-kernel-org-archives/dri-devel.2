Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7B3606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+hsKSGm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GLpUnzHd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9658510E159;
	Mon, 21 Dec 2026 07:21:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F01410E159
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:21:07 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL6hn7D379292
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:21:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=; b=D+hsKSGmuPU/ThJJ
 CL4xGtCFekgbEeRuti4xWAAwN1uRYI6HqLesnvSq7PAnKhfsSnecT/oiUj/6W0Bw
 qAwQeYNq2k5WrlYxvx1XQKDHMp6gfzfR5d5F71cV2Zh6zKrE88LOlZDwGwwGze7B
 ijlQpre/XfgtRlydARt8AnZGQ/e9HbPTwoKucurDU4kEZcZk2vSeZSIEiWCIFnlV
 q3/e7PHpg5e0BiJWwP8IrHDtN/cy7EXCAzuSlewgBUrFRdqNxhb7OmvkZF/bh2Ye
 CJarNVkxE7ZxDb9v/Xq6TPt8FdUuDYotiKKtdh2tu2fNxDHhOoF3iyIBVGVg4O66
 fGOGWA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rg3ry-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:21:06 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f583ef6a8cso16110975ad.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797837666; x=1798442466;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=;
 b=GLpUnzHdAXQDuSsYSvuk7fjyqiY/ovnQJNkcL/IohqNKkhc9c4etMvVODM9h9UGto7
 9LhZmqEzdJIjmohzAl5vgfCFJW5kdb7Is7s3INrHn66EQRcX0FRJBjsrF7YO/AhqJrdp
 bQXKm/zWB0O2r9nweBEiCEgNxDrgs4Jxd1BlZb/4IH9um0wHCB2eQ2UYjBYay8aPX6pl
 e1fsUGkSoJHkryUYNjBvhKtmwgXNENV1Er9PqTM+jpQeiDDdzxzaAH+kTUGhWVuNvzZj
 cdLU0UXwvdUV4LtQNSwDnYyfIW74GrF0/FVWhL7ucZ33A41yrfG+Kw7IkWZmlIYhrpnS
 niJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797837666; x=1798442466;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=;
 b=vx/da+Q8l/0zGqefYONY6uelh+5egsISa4ZRDQTCCMEULfg2UR0VTm2OacoKIAUtq0
 8EGXVJG9yXxqvx/JRlzkRm6nYWQa5COSFo8H+xXSoIfrqng/T6n55jo7vaF0kLIRRHXZ
 Evk9sFxYsoJNgwd3H35e4Qpd/55yXdG1rwmh91H5YwQkhiH1wuevqiVdQMhzx+gJsTDh
 YA3oIxoy6/NC/jWs3PloOijWZ0mVoVEGV5fX2sDMf4/rcglh4Gw22XpHz83lz/9D9NQM
 kp74UYYDsHRkaNXatz/IW8UhSJnjHb0PYkRS7SXX4II+Y3FOnOjtLiHMhh6uNRwjxL5I
 OStQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE/R6UG4KGVp0k9G20U1GOoVnM/FgjNZ3Xaawlk0ZJxrU9EjXMfsT+JUw6J7eLHeK+a+X/l/a039/E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBBOqcOZaZL66fwJnUQfGkJkbDIiDZEw1V+qsqCz9mClzriiCP
 fKkRIbGE108iROgZRVaSM9UCq3yHsaYj/GCfHNy3UsnwGBFqZsdp2s/BQhEGAtQICdl9wlctON5
 g8LYBQIQzxRvkbbzQeYnPZC0PZ6d3uvYp4CtatfpQ4/gHUJvMVtYv5qKb6H04T0CEgPIw0iM=
X-Gm-Gg: AZFdTZcSw6HUEoOcS+3ZQrIO1Uanqx0CJZo7/CPQNsJeHMQ0qSNUBftDSQDDugnyIlP
 025hrgksYaSX4GzipAHhOkB8eyzAZJAS7Wb2IYCDAoEvRLiIAjHfnvnhIGY4V6OhDRxYaxfHJch
 s13GS/yYPHif9gJf57cVrjtbS5hGFAel2rR7TZpYkEeepSNaTET6oCD/8sB2qK0SqkHBENFvCf+
 8kIbosmp/NqGGpKqzCguGvFNxW1O9NJE1XxXPcbD5UFfgPzWJ4UIQNi0YzgqLP8Xjx4N1lZqM/8
 pDbUIv+3wh5782IKQorgPU3tE5MbnQUC4sOQyBzsuVmXixvxZKG/PKrCxJz2oAAI/sFd5tCUHGb
 H/TiIn+ieOpI0dobdAI+edOWBDBkNDoNTskYURfUqzlen41uzbSdZvqMOBsafVmMiSYWHHIEP+r
 vidkc6KlUxXw==
X-Received: by 2002:a17:903:2311:b0:2ed:b7e4:f5b with SMTP id
 d9443c01a7336-2f58ccc004bmr46113085ad.40.1797837666087; 
 Sun, 20 Dec 2026 23:21:06 -0800 (PST)
X-Received: by 2002:a17:903:2311:b0:2ed:b7e4:f5b with SMTP id
 d9443c01a7336-2f58ccc004bmr46112945ad.40.1797837665593; 
 Sun, 20 Dec 2026 23:21:05 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f752673088sm5504075ad.8.2026.12.20.23.20.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 23:21:05 -0800 (PST)
Date: Mon, 21 Dec 2026 12:50:56 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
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
Message-ID: <ayjTWLRAvvr/Xyc7@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
 <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
 <DNO20P0VA1LP.14C4PVJCLAZU7@bootlin.com>
 <20261218181820.GB1102805@killaraus.ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218181820.GB1102805@killaraus.ideasonboard.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX/ucbmGohjZAX
 R6T32YLJEOu5IDFdIm4jDBslW1q45Sv8Igbp/PS66+1ketdoflRjRk/d6MwC1YqUnz2l4BiVAOy
 xB5iq0gDKe2cMmDGumlMhafH8D5gNkf4eKSMLWAiPcPEySAHJRW2nTCOzarztR9TXc6b6epTcDD
 71U3G5Rg+SggpihBj6C/i6dGXWw0ylRFmLEuaAXGA+/gT6bfYj6PjQ2IY4pQXHOmSfse0otxJKj
 PyRTo1FnE2XWylf04GlGQ+foAbyrMDZ7T1aFvz11kB04BPZgcl3O4JFLa1IgBeuln6D3rufwRcX
 zqNwk711ScQ79epazivGPAR2LIyGBDwzKAw8Gd25Q78L3ZqlLKJ4i88Lg3g83X1jedbHMtv5/a9
 Q0DsQEHT81PCFVTSci3IvCSOkC76q0a2tnies8NDOHgQiaxdu7nkLEs2OkVf3jBXNfXLR5341FJ
 VeAu0/GO1Zuf5yq0LgA==
X-Proofpoint-GUID: haKBes05e-ZEa6iZhkth3JMDSpkkHSHc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfXwcmdZlQc7Vc9
 BU1RdXdPQjMaaI7siBpJ41CJzxCUm2KKlnie/VIQ1oFmK9fclm/MGv5RS0l4s9/CpTQ3RiB17V6
 cbFqFVAh0kUcRX1J088Pn+ohZKu3nkg=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28d362 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Kz8-B0t5AAAA:8 a=EUspDBNiAAAA:8 a=oR8i_hDiTYMFqalzM8gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-ORIG-GUID: haKBes05e-ZEa6iZhkth3JMDSpkkHSHc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210020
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

On Fri, Dec 18, 2026 at 08:18:20PM +0200, Laurent Pinchart wrote:
> On Fri, Dec 18, 2026 at 07:02:09PM +0100, Luca Ceresoli wrote:
> > On Fri Dec 18, 2026 at 8:03 AM CET, Mohit Dsor wrote:
> > > On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
> > >> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> > >> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > >> > > Hello,
> > >> > >
> > >> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > >> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > >> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > >> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > >> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > >> > > >
> > >> > > > The driver supports:
> > >> > > > - EDID read and mode filtering via custom MCU command protocol
> > >> > > > - HPD detection and interrupt handling
> > >> > > > - HDMI audio output via I2S
> > >> > > > - Firmware upgrade via sysfs
> > >> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > >> > > >
> > >> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > >> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > >
> > >> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > >> > > > new file mode 100644
> > >> > > > index 000000000000..8700933ba0f0
> > >> > > > --- /dev/null
> > >> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > >> > > > @@ -0,0 +1,10 @@
> > >> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > >> > > > +Date:		July 2026
> > >> > > > +KernelVersion:	7.3
> > >> > >
> > >> > > This should be 7.5 now.
> > >> > Will be fixed in v19
> > >> > >
> > >> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > > +Description:
> > >> > > > +		Read: Returns the current firmware version loaded on the
> > >> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > >> > > > +
> > >> > > > +		Write: Triggers a firmware upgrade of the chip using the
> > >> > > > +		firmware file loaded via the firmware loader.
> > >> > >
> > >> > > Other then debugging, what is the use case for triggering a firmware
> > >> > > upgrade? It seems to creates lots of complications in the code and exposes
> > >> > > and race conditions (see sashiko-reported issues). Maybe starting with a
> > >> > > simpler driver which loads only at probe time would help reviewing.
> > >> > >
> > >> > > In case that was discussed previously: sorry, I didn't find the discussion
> > >> > > after a quick look at the (many!) previous iterations, can you point me to
> > >> > > the exact thread?
> > >> > The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> > >> > firmware post-deployment (e.g. via a distro package shipping a new .bin file).
> > >>
> > >> Sorry about the delay, but I'm still not sure about the use case.
> > >>
> > >> Can't the probe function just get the firmware from /lib/firmware as usual
> > >> and send it to the device, at probe time, before the device starts being
> > >> used?
> > >>
> > >> The distros do take care of upgrading the linux-firmware packages.
> > >>
> > >> What am I missing here?
> > > The LT9611C MCU has internal flash memory — the firmware is written permanently into the chip's onboard flash, not loaded to
> > > RAM at each boot. So request_firmware() here is not the typical "load firmware before device is used" pattern — it's a
> > > flash-write operation.
> > >
> > > At probe, the driver checks the version stored in the chip's flash:
> > > - If version == 0 (factory-blank flash), it provisions the chip from the file in /lib/firmware.
> > > - If version != 0, the chip is already running firmware and there's no need to reflash — doing so unconditionally would add
> > >   significant probe latency and risk disrupting an already-functional chip.
> > >
> > > The sysfs firmware attribute exists for the upgrade-after-provision case: when a distro ships a newer linux-firmware package
> > > with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash via the sysfs attribute. The driver intentionally
> > > does not auto-upgrade at probe because comparing file version vs chip version would add I2C reads and complicate error
> > > handling, with the upgrade being a disruptive flash-erase/write cycle.
> 
> Isn't this reinventing the wheel ? There's a firmware upload API,
> firmware_upload_register(), that creates sysfs attributes and exposes a
> standardized API to upload firmware in permanent storage. Is there a
> reason you can't use it ?
The firmware_upload_register() API is designed for cases where userspace provides raw firmware bytes through sysfs. This
  driver takes a different approach: firmware lives in the standard linux-firmware package and is loaded via
  request_firmware(), the same mechanism used for every other kernel-managed firmware. The sysfs attribute here is a simple
  trigger to re-run the same load-and-flash logic as probe time, without requiring any userspace tooling beyond having the
  linux-firmware package installed.
> 
> > I see, thanks for the clarification. I'm not sure I have read it in the
> > commit message, ,so maybe it's worth a mention.
> > 
> > I took note of your v20 to review it.
> 
> -- 
> Regards,
> 
> Laurent Pinchart
