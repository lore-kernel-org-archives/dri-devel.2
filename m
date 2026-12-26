Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A958F606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alum.mit.edu header.i=@alum.mit.edu header.a=rsa-sha256 header.s=selector2 header.b=WXrLpQ3N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D54610E6AD;
	Sat, 26 Dec 2026 19:02:28 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11021073.outbound.protection.outlook.com [40.107.208.73])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6819910E6AD
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:02:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NViPL2MsNx8o3ArqC4ERZZWHwcrA9+7UIujovgeqpbTrb3rgbRJ2P6XgDdBlDEyMTi6sk9FpK8wUM62VEi7yWaENc1smQ1an5a0Y3ezSn77Q1cI/NUG3mAM6tqGl0efLoL+XxmJlqSmBySqVPJjUZlkJQUTO7Aeua1iLg1B6A8gdGrNZrcGwhe1UOq/kZe+ZK+iHewUcqymahWm0MOd0bQ5jaD+eJH6pgYZ7/Ueg+V19QhQDfjzYg0fTQkzf97RdJIs89N8ySx4vRF+AimRnJ9Abq9wvfXwBBh5/ghtaDK+mfq8Pyo32UuXaccWya5RCBxmmciu6BLHJUP35+RVIVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DlfJhJuFXk/d2znhfwpQmmID+Zn+jhxfxne2+C0apxc=;
 b=kpLeVxLnlx3d6hwxTfImhovhA5G4OEx4gh1OZiUVD82ddoe2zSETI0t2FhHzA3U8oyAgIiEYvRS5QWMvMEogEnW1wnDNPGR2ufrKogovqDYBnMtWRtSkYh+D+VM9pnCP3RhUr69OMVY/pZ9rccdvmJEEdHJMO3DHgzemr9SHET2GOkX1VUeKSmg4Ljnz11rGzToR3pTjfS5VCr8o1PGhT2xRvDTQC3/tLgBTjIy/mzElh9QHKD1LQc6ARrsSBtIqxE3rB8iz1I+lx7mmG/4P0iPVCdlbFL2//doXiWaFG4QB7l/HDqOnK9cddDo0cWm8FwQj7dO5n9ZUHfMLJcm9Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 18.7.68.33) smtp.rcpttodomain=lists.freedesktop.org
 smtp.mailfrom=alum.mit.edu; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=alum.mit.edu; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alum.mit.edu;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DlfJhJuFXk/d2znhfwpQmmID+Zn+jhxfxne2+C0apxc=;
 b=WXrLpQ3NlGS57lZXAQpVqGlMsbuQA+GHk8gp+A2x9OM+t2wWFc4kUniqdEm27JcmV6QWPRqCayZPRtvPrzvsg1gTbn3osmAOJuxPa7So06/a1oHloWjFBrt4mKnyUIzLUdoI5Q+SW7/kR7UmPDej2xnpl79RdCRue7hLyxt2FsI=
Received: from BN0PR03CA0004.namprd03.prod.outlook.com (2603:10b6:408:e6::9)
 by CY5PR12MB6034.namprd12.prod.outlook.com (2603:10b6:930:2e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 19:02:19 +0000
Received: from BN5PEPF0004698D.namprd02.prod.outlook.com
 (2603:10b6:408:e6:cafe::72) by BN0PR03CA0004.outlook.office365.com
 (2603:10b6:408:e6::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sat,
 26 Dec 2026 19:02:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 18.7.68.33)
 smtp.mailfrom=alum.mit.edu; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=alum.mit.edu;
Received-SPF: Pass (protection.outlook.com: domain of alum.mit.edu designates
 18.7.68.33 as permitted sender) receiver=protection.outlook.com; 
 client-ip=18.7.68.33; helo=outgoing-alum.mit.edu; pr=C
Received: from outgoing-alum.mit.edu (18.7.68.33) by
 BN5PEPF0004698D.mail.protection.outlook.com (10.167.245.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 19:02:18 +0000
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41]) (authenticated bits=0)
 (User authenticated as imirkin@ALUM.MIT.EDU)
 by outgoing-alum.mit.edu (8.14.7/8.12.4) with ESMTP id 6BQJ2Gsf027086
 (version=TLSv1/SSLv3 cipher=AES128-GCM-SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 14:02:17 -0500
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so662081866b.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:02:17 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErHwlUOeE4169u2MIIXj0y5zyr6O/hZjyubG9+0E4dtJ2w7BYx0vZAc7Jg0TJJoRy4Hc7nds/IkoZWE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEinH61awAOw3Dpnk7qRIDIJkQfEYgdjBs5/sOYF9xNw9fsDBiA
 p6mCGXqRBEXhEYxNiUfgg1uC8z+SEI/HZJO2wLW7nhoyjzMbNfMYjJtbLlunVRc/Hdsj3EX/NsY
 hBkOh4KoD+tCl01cfwsRzVsCj+Kx7G70=
X-Received: by 2002:a17:907:3d44:b0:c58:3b17:c4fb with SMTP id
 a640c23a62f3a-c59ea7d3b85mr974708666b.15.1798311735879; Sat, 26 Dec 2026
 11:02:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225054533.203088-1-hirap1939@gmail.com>
In-Reply-To: <20261225054533.203088-1-hirap1939@gmail.com>
From: Ilia Mirkin <imirkin@alum.mit.edu>
Date: Sat, 26 Dec 2026 14:02:02 -0500
X-Gmail-Original-Message-ID: <CAKb7Uvjj71VYwoE7YHKAuvFSaCiMrJOqfhbfzPSFPZGQtAzRhQ@mail.gmail.com>
X-Gm-Features: Aa3M54rKUdmPsYN9G_FYfm5YthTB07t1k7EdZCFto686JvtrGZ1In8-gamnt2vE
Message-ID: <CAKb7Uvjj71VYwoE7YHKAuvFSaCiMrJOqfhbfzPSFPZGQtAzRhQ@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau/disp: program HDMI audio AVAL on MCP89
To: Hiraku Sato <hirap1939@gmail.com>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>, 
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>
Content-Type: multipart/alternative; boundary="000000000000366f6d06638e14d3"
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698D:EE_|CY5PR12MB6034:EE_
X-MS-Office365-Filtering-Correlation-Id: e7751ab5-e4c5-4698-ecb8-08df6382c352
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|41320700013|43022699015|36860700016|786006|376014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261102123227099003|261022115727099003|261021135927099003|261022113327099003|261022105027099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261009223027099003|6133799003|56012099006|13003099007|8096899003;
X-Microsoft-Antispam-Message-Info: 9plrmcUJpQIlX+bSEDfJooATaAdAKMeCmkHotFlR8Kue6yiJTXhYul1LfhF+otcpmp5Ndr+e7BA6FCYTk214IjQfwqDsYbGA76sMHehl6aKaRQk6ZA6l67xPO3o43EWw+OgNtQXkhfWBQ5ay0t4I5WrWxGz91NTlYed2TLb0k1XfOdvhuP3Yyw7w8HUI0mPfynQfUZ3eLfihFyM2aX82AhPSTfVAg0oJcssN30GUEyegKzlrmYPZTyCgysyq5oZuDItlSO3ReZ88ByL6N6vb1ohOjH1L7UX3Kw41jptp+UkwrmdZllM5/JcDw2RA1y1X0lPf8DG/H6dgbI6s4dt0acb7Zg1N5bdJ6ycVvcszjiCo5Jt4fgAxixKnWkO1gRxtK5f11fRWDQUXd7Yiyh9AptkK8nnFbuHSak57oD5AybRNBbGOjUBu2ql45X2R6oJTVIu9f2NhNOPl2i2PE6nNlugaEdgkkA7AtlWzMI5PgBxRqJc8GB1JUgpCnhB+GmkY6BKKpJAlxDxlDwzU7gN9W9ufsiuBCRCrwlQWG1ad8IaAvVwG0bvigW9cN8EHnGSmdXu/9rtPbdacrzNxxhtJBBnfWOZC2E/Hx3AiAzbpDj1qI0x2nUMswa4otvgbH44h2j7Qs+UwcT2x1aYoOfR+IQ==
X-Forefront-Antispam-Report: CIP:18.7.68.33; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:outgoing-alum.mit.edu; PTR:outgoing-alum.mit.edu;
 CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(41320700013)(43022699015)(36860700016)(786006)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261102123227099003)(261022115727099003)(261021135927099003)(261022113327099003)(261022105027099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261009223027099003)(6133799003)(56012099006)(13003099007)(8096899003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zgps9ECSv1eeFmkiGgslOu0RBLNE8G6bS3tk8yqDVt5sEcARxDHt/rvyGPnOojRCxbG2gKoXXaYxbg0VN4+6P4kfpU07Oo6xBNVHzVZx9T2bv/jSVBtDqEU+/80MXEuiYLD54PQB2ENR53RL9ndpD63TJ7CdhRKA+xZ5CFo5udkEwgMlqV+nBMheddtbAMWmHWgABrCY7OUpX5/Nxe1zQM7/NKBCSrKoEhF2NnWHwLYA3/fdTSj9lDc0Fl4L1+iNMr7Dc4fNJFSsPtGZ7n3UvJk4wD1R9wYNUkDhRRfLq7PTuJzexfkVHHrHQ4xgEZtLLXbvhW37/TKuuPWwol/84vg0Ufo/YatlNif97ZqUFpdpzpxkJu1ny1XXne7dY/xRbyEJwSF7W3GkUtDLsJv7hxCNt/C4Y0vjARAYp0doTX8xBRkKuav7NDOl5kG/1jAQ
X-OriginatorOrg: alum.mit.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 19:02:18.1468 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7751ab5-e4c5-4698-ecb8-08df6382c352
X-MS-Exchange-CrossTenant-Id: 3326b102-c043-408b-a990-b89e477d582f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3326b102-c043-408b-a990-b89e477d582f; Ip=[18.7.68.33];
 Helo=[outgoing-alum.mit.edu]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6034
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000366f6d06638e14d3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'm curious if you've looked at a mmiotrace of the blob driver for this.
Unfortunately I wasn't able to find an existing one after looking through
old bugs, private repos, etc. I do have one for a GT215 here:
https://people.freedesktop.org/~imirkin/traces/nva3/ and there are no
writes to the AVAL registers that I can see. In a vbios I have for MCP89, I
also don't see any writes there either -- one might have expected the vbios
to set these things up "correctly".

We haven't had to program these for other GT21x chips (which are the most
similar to MCP89). I'm 99% sure that at least some people had working audio
in some GT21x HDMI configurations. Perhaps there's something completely
different going wrong -- maybe this sequence of magic things
in gt215_sor_hdmi_ctrl needs to be slightly different to account for the
different clock (set some extra bits, etc)?

I'm sure your approach also functions, but I suspect these values are meant
to be determined automatically (and correctly). The chip and/or vbios
should know about the different clocks. The tegra code
(drivers/gpu/drm/tegra/hdmi.c:tegra_hdmi_setup_audio) seems to write
slightly different values in adjacent registers as well, so I'm not sure
the strategy is exactly 1:1 with nouveau's in terms of letting the hw
generate things, as I see it write the N/CTS values as well. (But I have a
weak understanding of these details, so perhaps it does match -- a bunch of
the extra bits being set by the tegra code are already pre-set in the
registers in my nva3 trace, for example.)

And finally, the Tegra HDMI driver writes these values *after* the reset
sequence, but before the CTRL value. No idea if that's potentially
important. Since the values are constant, perhaps it'd be sufficient to
write them on initialization once.

Cheers,

  -ilia

On Fri, Dec 25, 2026 at 11:33=E2=80=AFAM Hiraku Sato <hirap1939@gmail.com> =
wrote:

> On the Mac mini 2010 (MCP89, GeForce 320M), HDMI audio playback runs
> without errors, but the sink stays silent.  The ELD is read correctly
> and the HDA stream is running.
>
> The cause is that the AVAL registers (0x61c470 + soff, one per sample
> rate, eight in total), which the SOR uses to generate the CTS of the
> HDMI ACR packets, are left at their reset values.  nouveau never
> programs them, and the reset values assume a 54MHz clock (54000 for
> 48kHz), while the HDA audio clock is 24MHz.  The resulting ACR packets
> are wrong and the sink mutes the audio.  54000 is also the value that
> NVIDIA's published GA102 dev_hdacodec manual lists as the reset value
> of AVAL_0480.
>
> Give MCP89 its own HDMI ctrl that writes 24000000 * N / (128 * fs) to
> the AVAL register of each rate before enabling HDMI, the same formula
> the Tegra HDMI driver uses for its AVAL registers, and otherwise reuses
> gt215_sor_hdmi_ctrl.
>
> Only MCP89 is changed, as it is the only chipset this was tested on.
> Other GT21x chipsets share gt215_sor_hdmi and may need the same fix,
> but were not tested.
>
> AI was also used to investigate the cause.  I reviewed the result and
> tested it on real hardware.
>
> Signed-off-by: Hiraku Sato <hirap1939@gmail.com>
> ---
> Tested on:
> - Mac mini 2010 (Macmini4,1), Sony TV, direct HDMI connection
> - 1920x1080: all seven sample rates from 32 to 192kHz play
> - 1280x720 and 1024x768: 48kHz and 44.1kHz play
> - Without this patch, no sample rate plays
>
> The 44.1kHz family (44.1k, 88.2k, 176.4k) does not divide evenly at
> 24MHz (26666.67), so I rounded it to 26667.  Audio plays with the
> rounded value, but I am not sure whether this is the right choice, so
> feedback would be appreciated.
>
>  .../gpu/drm/nouveau/nvkm/engine/disp/gt215.c  |  6 ++--
>  .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |  3 ++
>  .../gpu/drm/nouveau/nvkm/engine/disp/mcp89.c  | 36 ++++++++++++++++++-
>  3 files changed, 41 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
> index 6318721b6..d5bba776c 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
> @@ -92,7 +92,7 @@ gt215_sor_dp =3D {
>         .watermark =3D g94_sor_dp_watermark,
>  };
>
> -static void
> +void
>  gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *data,
> u32 size)
>  {
>         struct nvkm_device *device =3D ior->disp->engine.subdev.device;
> @@ -115,7 +115,7 @@ gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, in=
t
> head, void *data, u32 siz
>         nvkm_mask(device, 0x61c53c + soff, 0x00010001, 0x00010001);
>  }
>
> -static void
> +void
>  gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *data,
> u32 size)
>  {
>         struct nvkm_device *device =3D ior->disp->engine.subdev.device;
> @@ -137,7 +137,7 @@ gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, in=
t
> head, void *data, u32 siz
>         nvkm_mask(device, 0x61c520 + soff, 0x00000001, 0x00000001);
>  }
>
> -static void
> +void
>  gt215_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8
> max_ac_packet, u8 rekey)
>  {
>         struct nvkm_device *device =3D ior->disp->engine.subdev.device;
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> index 5d682a774..95f249b25 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> @@ -150,6 +150,9 @@ void g94_sor_dp_watermark(struct nvkm_ior *, int, u8)=
;
>
>  extern const struct nvkm_ior_func_bl gt215_sor_bl;
>  extern const struct nvkm_ior_func_hdmi gt215_sor_hdmi;
> +void gt215_sor_hdmi_ctrl(struct nvkm_ior *, int, bool, u8, u8);
> +void gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *, int, void *, u32);
> +void gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *, int, void *, u32);
>  void gt215_sor_dp_audio(struct nvkm_ior *, int, bool);
>  extern const struct nvkm_ior_func_hda gt215_sor_hda;
>
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> index e0c5fb6df..73a539bb9 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> @@ -26,6 +26,40 @@
>
>  #include <nvif/class.h>
>
> +/*
> + * Audio clock reference values (AVAL), one per sample rate, in the orde=
r
> + * 32k, 44.1k, 88.2k, 176.4k, 48k, 96k, 192k and default.  Their reset
> + * values assume a 54MHz clock, but the HDA audio clock is 24MHz, so eac=
h
> + * value here is 24000000 * N / (128 * fs).  With the reset values the
> + * ACR packets are wrong and the sink mutes the audio.
> + */
> +static const u32
> +mcp89_sor_hdmi_aval[] =3D {
> +       24000, 26667, 26667, 26667, 24000, 24000, 24000, 24000,
> +};
> +
> +static void
> +mcp89_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8
> max_ac_packet, u8 rekey)
> +{
> +       struct nvkm_device *device =3D ior->disp->engine.subdev.device;
> +       const u32 soff =3D nv50_ior_base(ior);
> +       int i;
> +
> +       if (enable) {
> +               for (i =3D 0; i < ARRAY_SIZE(mcp89_sor_hdmi_aval); i++)
> +                       nvkm_wr32(device, 0x61c470 + soff + i * 4,
> mcp89_sor_hdmi_aval[i]);
> +       }
> +
> +       gt215_sor_hdmi_ctrl(ior, head, enable, max_ac_packet, rekey);
> +}
> +
> +static const struct nvkm_ior_func_hdmi
> +mcp89_sor_hdmi =3D {
> +       .ctrl =3D mcp89_sor_hdmi_ctrl,
> +       .infoframe_avi =3D gt215_sor_hdmi_infoframe_avi,
> +       .infoframe_vsi =3D gt215_sor_hdmi_infoframe_vsi,
> +};
> +
>  static const struct nvkm_ior_func_dp
>  mcp89_sor_dp =3D {
>         .lanes =3D { 3, 2, 1, 0 },
> @@ -45,7 +79,7 @@ mcp89_sor =3D {
>         .power =3D nv50_sor_power,
>         .clock =3D nv50_sor_clock,
>         .bl =3D &gt215_sor_bl,
> -       .hdmi =3D &gt215_sor_hdmi,
> +       .hdmi =3D &mcp89_sor_hdmi,
>         .dp =3D &mcp89_sor_dp,
>         .hda =3D &gt215_sor_hda,
>  };
> --
> 2.56.1
>
>

--000000000000366f6d06638e14d3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I&#39;m curious if you&#39;ve looked at a mmiotrace of the=
 blob driver for this. Unfortunately I wasn&#39;t able to find an existing =
one after looking through old bugs, private repos, etc. I do have one for a=
 GT215 here:=C2=A0<a href=3D"https://people.freedesktop.org/~imirkin/traces=
/nva3/">https://people.freedesktop.org/~imirkin/traces/nva3/</a> and there =
are no writes to the AVAL registers that I can see. In a vbios I have for M=
CP89, I also don&#39;t see any writes there either -- one might have expect=
ed the vbios to set these things up &quot;correctly&quot;.<div><br></div><d=
iv>We haven&#39;t had to program these for other GT21x chips (which are the=
 most similar to MCP89). I&#39;m 99% sure that at least some people had wor=
king audio in some GT21x HDMI configurations. Perhaps there&#39;s something=
 completely different going wrong -- maybe this sequence of magic things in=
=C2=A0gt215_sor_hdmi_ctrl needs to be slightly different to account for the=
 different clock (set some extra bits, etc)?<div><br></div><div>I&#39;m sur=
e your approach also functions, but I suspect these values are meant to be =
determined automatically (and correctly). The chip and/or vbios should know=
 about the different clocks. The tegra code (drivers/gpu/drm/tegra/hdmi.c:t=
egra_hdmi_setup_audio) seems to write slightly different values in adjacent=
 registers as well, so I&#39;m not sure the strategy is exactly 1:1 with no=
uveau&#39;s in terms of letting the hw generate things, as I see it write t=
he N/CTS values as well. (But I have a weak understanding of these details,=
 so perhaps it does match -- a bunch of the extra bits being set by the teg=
ra code are already pre-set in the registers in my nva3 trace, for example.=
)</div><div><br></div><div>And finally, the Tegra HDMI driver writes these =
values *after* the reset sequence, but before the CTRL value. No idea if th=
at&#39;s potentially important. Since the values are constant, perhaps it&#=
39;d be sufficient to write them on initialization once.</div><div><br></di=
v><div>Cheers,</div><div><br></div><div>=C2=A0 -ilia</div></div></div><br><=
div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec=
 25, 2026 at 11:33=E2=80=AFAM Hiraku Sato &lt;<a href=3D"mailto:hirap1939@g=
mail.com" target=3D"_blank">hirap1939@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex">On the Mac mini 2010 (MCP89,=
 GeForce 320M), HDMI audio playback runs<br>
without errors, but the sink stays silent.=C2=A0 The ELD is read correctly<=
br>
and the HDA stream is running.<br>
<br>
The cause is that the AVAL registers (0x61c470 + soff, one per sample<br>
rate, eight in total), which the SOR uses to generate the CTS of the<br>
HDMI ACR packets, are left at their reset values.=C2=A0 nouveau never<br>
programs them, and the reset values assume a 54MHz clock (54000 for<br>
48kHz), while the HDA audio clock is 24MHz.=C2=A0 The resulting ACR packets=
<br>
are wrong and the sink mutes the audio.=C2=A0 54000 is also the value that<=
br>
NVIDIA&#39;s published GA102 dev_hdacodec manual lists as the reset value<b=
r>
of AVAL_0480.<br>
<br>
Give MCP89 its own HDMI ctrl that writes 24000000 * N / (128 * fs) to<br>
the AVAL register of each rate before enabling HDMI, the same formula<br>
the Tegra HDMI driver uses for its AVAL registers, and otherwise reuses<br>
gt215_sor_hdmi_ctrl.<br>
<br>
Only MCP89 is changed, as it is the only chipset this was tested on.<br>
Other GT21x chipsets share gt215_sor_hdmi and may need the same fix,<br>
but were not tested.<br>
<br>
AI was also used to investigate the cause.=C2=A0 I reviewed the result and<=
br>
tested it on real hardware.<br>
<br>
Signed-off-by: Hiraku Sato &lt;<a href=3D"mailto:hirap1939@gmail.com" targe=
t=3D"_blank">hirap1939@gmail.com</a>&gt;<br>
---<br>
Tested on:<br>
- Mac mini 2010 (Macmini4,1), Sony TV, direct HDMI connection<br>
- 1920x1080: all seven sample rates from 32 to 192kHz play<br>
- 1280x720 and 1024x768: 48kHz and 44.1kHz play<br>
- Without this patch, no sample rate plays<br>
<br>
The 44.1kHz family (44.1k, 88.2k, 176.4k) does not divide evenly at<br>
24MHz (26666.67), so I rounded it to 26667.=C2=A0 Audio plays with the<br>
rounded value, but I am not sure whether this is the right choice, so<br>
feedback would be appreciated.<br>
<br>
=C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/gt215.c=C2=A0 |=C2=A0 6 ++--<br>
=C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/ior.h=C2=A0 =C2=A0 |=C2=A0 3 ++<=
br>
=C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/mcp89.c=C2=A0 | 36 +++++++++++++=
+++++-<br>
=C2=A03 files changed, 41 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c b/drivers/gpu=
/drm/nouveau/nvkm/engine/disp/gt215.c<br>
index 6318721b6..d5bba776c 100644<br>
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c<br>
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c<br>
@@ -92,7 +92,7 @@ gt215_sor_dp =3D {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .watermark =3D g94_sor_dp_watermark,<br>
=C2=A0};<br>
<br>
-static void<br>
+void<br>
=C2=A0gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *da=
ta, u32 size)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nvkm_device *device =3D ior-&gt;disp-&gt=
;engine.subdev.device;<br>
@@ -115,7 +115,7 @@ gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int =
head, void *data, u32 siz<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 nvkm_mask(device, 0x61c53c + soff, 0x00010001, =
0x00010001);<br>
=C2=A0}<br>
<br>
-static void<br>
+void<br>
=C2=A0gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *da=
ta, u32 size)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nvkm_device *device =3D ior-&gt;disp-&gt=
;engine.subdev.device;<br>
@@ -137,7 +137,7 @@ gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int =
head, void *data, u32 siz<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 nvkm_mask(device, 0x61c520 + soff, 0x00000001, =
0x00000001);<br>
=C2=A0}<br>
<br>
-static void<br>
+void<br>
=C2=A0gt215_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 m=
ax_ac_packet, u8 rekey)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nvkm_device *device =3D ior-&gt;disp-&gt=
;engine.subdev.device;<br>
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h b/drivers/gpu/d=
rm/nouveau/nvkm/engine/disp/ior.h<br>
index 5d682a774..95f249b25 100644<br>
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h<br>
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h<br>
@@ -150,6 +150,9 @@ void g94_sor_dp_watermark(struct nvkm_ior *, int, u8);<=
br>
<br>
=C2=A0extern const struct nvkm_ior_func_bl gt215_sor_bl;<br>
=C2=A0extern const struct nvkm_ior_func_hdmi gt215_sor_hdmi;<br>
+void gt215_sor_hdmi_ctrl(struct nvkm_ior *, int, bool, u8, u8);<br>
+void gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *, int, void *, u32);<br=
>
+void gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *, int, void *, u32);<br=
>
=C2=A0void gt215_sor_dp_audio(struct nvkm_ior *, int, bool);<br>
=C2=A0extern const struct nvkm_ior_func_hda gt215_sor_hda;<br>
<br>
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c b/drivers/gpu=
/drm/nouveau/nvkm/engine/disp/mcp89.c<br>
index e0c5fb6df..73a539bb9 100644<br>
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c<br>
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c<br>
@@ -26,6 +26,40 @@<br>
<br>
=C2=A0#include &lt;nvif/class.h&gt;<br>
<br>
+/*<br>
+ * Audio clock reference values (AVAL), one per sample rate, in the order<=
br>
+ * 32k, 44.1k, 88.2k, 176.4k, 48k, 96k, 192k and default.=C2=A0 Their rese=
t<br>
+ * values assume a 54MHz clock, but the HDA audio clock is 24MHz, so each<=
br>
+ * value here is 24000000 * N / (128 * fs).=C2=A0 With the reset values th=
e<br>
+ * ACR packets are wrong and the sink mutes the audio.<br>
+ */<br>
+static const u32<br>
+mcp89_sor_hdmi_aval[] =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A024000, 26667, 26667, 26667, 24000, 24000, 24000=
, 24000,<br>
+};<br>
+<br>
+static void<br>
+mcp89_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 max_ac=
_packet, u8 rekey)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct nvkm_device *device =3D ior-&gt;disp-&gt=
;engine.subdev.device;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0const u32 soff =3D nv50_ior_base(ior);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int i;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (enable) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt=
; ARRAY_SIZE(mcp89_sor_hdmi_aval); i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0nvkm_wr32(device, 0x61c470 + soff + i * 4, mcp89_sor_hdmi_aval[i]=
);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0gt215_sor_hdmi_ctrl(ior, head, enable, max_ac_p=
acket, rekey);<br>
+}<br>
+<br>
+static const struct nvkm_ior_func_hdmi<br>
+mcp89_sor_hdmi =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.ctrl =3D mcp89_sor_hdmi_ctrl,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.infoframe_avi =3D gt215_sor_hdmi_infoframe_avi=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.infoframe_vsi =3D gt215_sor_hdmi_infoframe_vsi=
,<br>
+};<br>
+<br>
=C2=A0static const struct nvkm_ior_func_dp<br>
=C2=A0mcp89_sor_dp =3D {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .lanes =3D { 3, 2, 1, 0 },<br>
@@ -45,7 +79,7 @@ mcp89_sor =3D {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .power =3D nv50_sor_power,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .clock =3D nv50_sor_clock,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .bl =3D &amp;gt215_sor_bl,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.hdmi =3D &amp;gt215_sor_hdmi,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.hdmi =3D &amp;mcp89_sor_hdmi,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .dp =3D &amp;mcp89_sor_dp,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .hda =3D &amp;gt215_sor_hda,<br>
=C2=A0};<br>
-- <br>
2.56.1<br>
<br>
</blockquote></div>

--000000000000366f6d06638e14d3--
