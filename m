Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF01606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQsJIxy/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXrnyWVS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8240F10E0E4;
	Fri, 18 Dec 2026 07:04:21 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4521B10E0E4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:04:10 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3bmAL4144787
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:04:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=; b=GQsJIxy/xp7L6dO5
 qd14MG6FDsVhi/B67N1bOnb46FIoniOWUk2JFcVx2uEtpqKY7KN/e/5YUhsEnKb3
 jPBnJe8mlHo6h1bQufqZNBbKG7xPidB/QiZIOBuXWQfdrKclHYGt3CJa1Lga7xNj
 groKKVkEIJReXwEI1Ki3y8wqSA9zEUCW0wiqZBsorF5vDIQgxpD+YRutH1O510OC
 WmrouuP9GLMSZKIRdGZaa2jAAivXnOd34g7/KlMe8vIGayYftZMDQYkeTLN6fie/
 Tjq7tyg5bVORDn+3F5E7ucOCSgnmuSVVRCYBku2RVwrOC71oPYXzDlOgH3CwuWun
 40oL3Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7habng-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:04:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386a65fca25so2002940eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797577448; x=1798182248;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=;
 b=gXrnyWVSqKRiJaCSGKba4HVhjstOvV5JP0cQ7gvi5/J0OABQdTLDZbFxblUMdheLLY
 lk2D5ZcYNXcK86uNmwdA+2Qh10O9tavWrDZvPoyACiJRC6E9xCT4JLuROgza+bQ29CS1
 8xW8VZ2U28NP6MNULXtrA0BSDYGXhNP4c30p9AyO3OzQeatuHdLcwiLOlaatNri3UZdD
 FTL/tiw6boFFFKcf6ErFEn4GNSKHO0rem28IXWfZdo1wBb026d1RerPJkkrGAAMsX0kk
 X0kLdDPQzwRpoPeon94mUM9RDmBbGJ8ZGTcMzl67UGFkSApOylkCamtbUK4wyg4U5RA4
 Y0Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797577448; x=1798182248;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=;
 b=oAzchW8pueEsw5eBhw2YcfI4QFXD/o9VBh+wdJcjeotRKZ2N1EzlzRabWkUCzcfg0D
 dI00+5VdOMAw4sSCV2i/vL/cMv2yyFr3cZZt4L9UlWb+vNcylmPxOitOg4CZejO1YyXK
 3t7A2/Da05sE5STVmnmhdOwABeAjvwk7cryozprafwbKahDbcgvkEBgZIWNufxiphxUG
 0x68VhHK8BCVlE1eE2DhK+WLJ4swd6UTKKQdbOeqns66zMnX2BAHpMyI11oIJKV2Qw8i
 Q25+A0MU0pj91N6zC25BCm/r/+V99m7XCXymQQao8BinJSRHdWsjueKyxNFqMWd9OBI2
 gkNg==
X-Forwarded-Encrypted: i=1;
 AL+hErEIdavqPPROVCeNnk+fQVpagA6c+cQxZP8sti41n0elujp9MwzdXjj0m5fopvCTA7DpQS3krc2Su1c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEipyGbuAZR7CERg8WYdUkGrtVZaYme2MF7ycT/YUNDNXjIvkhX
 K0MAtkd/JXg72uVtZNLnV7R3t14+fJ9W2EdWqexa5YOza64zeIcdbfT/b3jBV1R8Nvv5kVhKwEF
 M9SFP7R+5KvJYSTk0YYjsda9V+OUYe1BVskZColj2PDgjJfWIFMtJdlAB4uAirKMJZ0OwZiQ=
X-Gm-Gg: AZFdTZdN3DvfhWdpM1TkJhkQnlzZm4vpib5nHEgQ0kgMzuZ5PQnfOx1YjQ47xxC2Boi
 uIbAs4L1TOBX+DwkFmAtaN4D8CQgPsQJMQDdQHAAe9uJhkVuUwzSMW3hcnPRhZB8vGM8KByDYdL
 WRCPRMZ9OCaCVp38DO8/qHkhtAn7aty9jjyfqFDw153bOtRhUDHZYQxxmLzNuncUpDLn6V+De3c
 2SrVRLmVyc84ukc5/IFjRVUU8khdQspCZTp4L790GLn2zM7XuTqwgKk2RsNTEr8rgPsYAQWTgID
 mfm3nhWf6Xg+OEfxW6sXYGlwLg8sAX/tq5DuCmJyM5rguLF4OrWo1+d0hiWyZv/85MyUpqVYOkm
 pIvu4OzBj8p52UvKo0ZOLlfFz2WlshtmiZw97P5wZGRhS2eVFcnfXazS4l7jAjQKNO+qKs0TdIh
 QKlIXqiqnatQ==
X-Received: by 2002:a05:7301:1f13:b0:386:bc40:1508 with SMTP id
 5a478bee46e88-38a725d17a1mr5594141eec.14.1797577447319; 
 Thu, 17 Dec 2026 23:04:07 -0800 (PST)
X-Received: by 2002:a05:7301:1f13:b0:386:bc40:1508 with SMTP id
 5a478bee46e88-38a725d17a1mr5594078eec.14.1797577446610; 
 Thu, 17 Dec 2026 23:04:06 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm24930386eec.15.2026.12.17.23.04.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:04:06 -0800 (PST)
Date: Fri, 18 Dec 2026 12:33:56 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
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
Message-ID: <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179727073298.265576.18304638759878635869.b4-reply@b4>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX0vmTPCTKstbs
 n61CcfEuvVJuSXtONqdEZKRs1GyV4fbXEkkAJCnjmJf0ScRlo+lcUgvHw4CUfroslTI+YYaHghm
 nMYHQaBpkf21FWZYIqJu4fdrplFDo6ZHODxzV1TgWV1jmWGg350TDxY2W64UlKT3c1OHv9a8Wbs
 gpLufSNZit6zcgoEvmg29b5sLxCJoRWRkOvwF3I7Q4MJKCUyEXKFqayvXi2EUnR+TCREXRuzfID
 1FMw7R+RUItHSC7gT9yb5xfHA3s6EImvGzN8N1+/X8abVHqFFFqscogD0E/7h4wnHr1k42tJSbl
 b9JnC6Nnyqc3XXmDRdnWvnN55j5BtiHjU7vbF9iIbYYU//bI2iJ67Ugm/kAfkHDmMZ4kzMcTr8T
 5U9a8s2de0NiV0hKTfdHUKpbmkFPhARaxwadQWCKIx8X52H+bHAgOTlnBIaxD7zePVTr9nzNmRK
 /oM2J7815Fhx4ki32yg==
X-Proofpoint-ORIG-GUID: bTarZPJoQu5uy0I3GryJG4QWvrP17qam
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24dae8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Kz8-B0t5AAAA:8 a=EUspDBNiAAAA:8 a=FR80wcXoVNK13sH0kZUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXw6vOG6khFAw6
 i8agxzggcwYCsGdRz1roEA2sYh3FANxWB7VHil274JS9PYwf3pJZzhq1HI6Oucy39iTn7URA6Oj
 4VogsQn98IBJSqurTYMdFItWICAFmeU=
X-Proofpoint-GUID: bTarZPJoQu5uy0I3GryJG4QWvrP17qam
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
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

On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > > Hello,
> > >
> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > > >
> > > > The driver supports:
> > > > - EDID read and mode filtering via custom MCU command protocol
> > > > - HPD detection and interrupt handling
> > > > - HDMI audio output via I2S
> > > > - Firmware upgrade via sysfs
> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > > >
> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > >
> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > > new file mode 100644
> > > > index 000000000000..8700933ba0f0
> > > > --- /dev/null
> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > > @@ -0,0 +1,10 @@
> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > > > +Date:		July 2026
> > > > +KernelVersion:	7.3
> > >
> > > This should be 7.5 now.
> > Will be fixed in v19
> > >
> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > > +Description:
> > > > +		Read: Returns the current firmware version loaded on the
> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > > > +
> > > > +		Write: Triggers a firmware upgrade of the chip using the
> > > > +		firmware file loaded via the firmware loader.
> > >
> > > Other then debugging, what is the use case for triggering a firmware
> > > upgrade? It seems to creates lots of complications in the code and exposes
> > > and race conditions (see sashiko-reported issues). Maybe starting with a
> > > simpler driver which loads only at probe time would help reviewing.
> > >
> > > In case that was discussed previously: sorry, I didn't find the discussion
> > > after a quick look at the (many!) previous iterations, can you point me to
> > > the exact thread?
> > The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> > firmware post-deployment (e.g. via a distro package shipping a new .bin file).
> 
> Sorry about the delay, but I'm still not sure about the use case.
> 
> Can't the probe function just get the firmware from /lib/firmware as usual
> and send it to the device, at probe time, before the device starts being
> used?
> 
> The distros do take care of upgrading the linux-firmware packages.
> 
> What am I missing here?
The LT9611C MCU has internal flash memory — the firmware is written permanently into the chip's onboard flash, not loaded to
RAM at each boot. So request_firmware() here is not the typical "load firmware before device is used" pattern — it's a
flash-write operation.

At probe, the driver checks the version stored in the chip's flash:
- If version == 0 (factory-blank flash), it provisions the chip from the file in /lib/firmware.
- If version != 0, the chip is already running firmware and there's no need to reflash — doing so unconditionally would add
  significant probe latency and risk disrupting an already-functional chip.

The sysfs firmware attribute exists for the upgrade-after-provision case: when a distro ships a newer linux-firmware package
with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash via the sysfs attribute. The driver intentionally
does not auto-upgrade at probe because comparing file version vs chip version would add I2C reads and complicate error
handling, with the upgrade being a disruptive flash-erase/write cycle.

> 
> Luca
> 
