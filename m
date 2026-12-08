Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99515606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8sJZ1UB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7012E10E80F;
	Tue,  8 Dec 2026 19:21:39 +0000 (UTC)
Received: from mail-ej2-f3.google.com (mail-ej2-f3.google.com [74.125.228.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F32F610E0F6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 17:33:24 +0000 (UTC)
Received: by mail-ej2-f3.google.com with SMTP id
 a640c23a62f3a-c5270391b33so159553266b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 09:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796751203; x=1797356003; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=snmgAm69KgBNn3Q/wSerWtgjpTIjnarY5eAdtBy6T/A=;
 b=q8sJZ1UB/YwhU7XYVs+XNGrDIRg/JT0b4gnNd0Wtc+e/SqAJgqwYPy0ibGmm7cLHER
 iMhL2/D7vAVayrXRb+5flcO49Crq+UV/i/5R6fcyVgP4//Wd8YpBbR2pW5bh0KOJdwQK
 YIzOhUaomnyv+NxgKslR/5tvR8TAJEozTrkuQbtcrL2RYjcFiMSfqJLc893bmOvsf7Dl
 Dk1awd1CDTVH56BsqaCmY3Z9tTi+8d3b6LkYymn6aLrTy8PN3sPLkDoWpuk5A+riVd3W
 oxaZ8lEfOr2gYisC095F5wVofWlg6KdMdBiNUMT4+JljilDyyaaBI6MCLislR0PEqY3p
 Zmww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751203; x=1797356003;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=snmgAm69KgBNn3Q/wSerWtgjpTIjnarY5eAdtBy6T/A=;
 b=TvK3mcuFq2DrNb4HHyzv7/hvzhxixXILR4nKMELMdRy1MxeHph+ndOhr9pvMnlmtDB
 YO+3jEtyyHAN9V7v/xaLp87GYugRELarZNnjHLmxnqK+c4Q4Gz6IBZzqWNwI6Dyda6qQ
 n1dJOm9UJDBlxecSdipdzb+gw/zpEVHnRVFUf25eiZ1BLQGQxeO/QsfWwpQcEKOIDNUW
 9SEaAef4lNYCHTOqJrXIjWarMWWpH3MHaLqUZFFIIaZhsD5Gw8UwKJd+MRLOkSugjCTs
 dJ0yLVEXn0JuPXDVVoRo4cpY0jYTuistoJkzVu9DMV3/QFIOCAUxNmacdNgGlLykKceQ
 bHYw==
X-Forwarded-Encrypted: i=1;
 AL+hErEP0Tlb3CO69WYfJnSpIH9iSqM9sZYJjxveJpHflgorlbQDhunJ4vuk0iWRUEmB7BlVTQf5SuPveCI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8khczHHG6XD5DxRD8DbOp/Hq4ygPpT3XWHIc08IgCb+O+fMEIY
 0ynWoXwCFqYzY+rqaCVzDg88JLN+Mc6Wm7y2M3+nJM47h0np6gkF213n
X-Gm-Gg: AZFdTZfhq3o/PW0juHcHpCBVGLGqbn69ghl65SmlKdn5xwOiFvO3E5CjhpoxkCIqKRL
 rygRH2u5ViwxXA/Il9u/wS01KrQzfiySqE2tftzfPJnjmOkaQH5rwLhjAPGD+Px6jbrkMqSHwkm
 sPQMrbmF1iwkp4E3OEqQ0L8fI9O4vKJhvsKpxGaXblKYSg9JyZE15dk0O5QqXMhVcse8N3D5HUC
 y6AefPWItfw2ilgkfw8irYq/5kAXNsgohtVXoP55VIcb/2HCtF3V8OWXJLDSMhX6R9GkJhFQKjN
 /MuBOkujTGL6x/ocFk+0eDqyP+/zEg9SlHeEnjbhTb2JPbxgrI9MtBPYx8bncx3UsSf+hUgjdnC
 +tFZfDyCJNn78OZvKM7ftOtAPs8KjEVlDk77T9SFlJYHYNlukZysXb1em3c10sfJR0FFFi1/EK0
 id0Yfp6rsNmTiO8UOsyHiBh7UKnuzf6+huWH5SoMAtJ/BwVVyemT9BUMhEc/X0zRAR+/3AS6+NI
 xomILTBmQWz3L/VqVBvNnurcleppVZosq713AA0fJ9u11GGXBOUqp16dFjQD3aJLThDV0FnChbw
 ieRemOF2kjlvCKYTh7Yo3Xap8XLRVqpkmQfeMrTN+5JhuQdK+W7dRj2LBvMezI4rwf38Sy0gfyF
 ubjU+3CIojHFbFCtVzox8sb/upg==
X-Received: by 2002:a17:906:ef0b:b0:c51:e6ed:9e0c with SMTP id
 a640c23a62f3a-c5595f7b1b8mr24267866b.12.1796751203185; 
 Tue, 08 Dec 2026 09:33:23 -0800 (PST)
Received: from zhongyuan-p1.home
 (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net.
 [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55924f4586sm19293866b.19.2026.12.08.09.33.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 09:33:22 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: beat@softbase.tech
Cc: abhinav.kumar@linux.dev, airlied@gmail.com,
 dri-devel@lists.freedesktop.org, federico@izzo.pro,
 freedreno@lists.freedesktop.org, jesszhan0024@gmail.com,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 lumag@kernel.org, marijn.suijten@somainline.org,
 robin.clark@oss.qualcomm.com, sean@poorly.run, simona@ffwll.ch
Subject: Re: [PATCH v2 0/2] drm/msm: fix CTL/LM swap on color management
 changes
Date: Tue,  8 Dec 2026 18:33:08 +0100
Message-ID: <20261208173308.4150270-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261101122943.8155-1-beat@softbase.tech>
References: <20261101122943.8155-1-beat@softbase.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 19:21:35 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 01, 2026 at 01:26:56PM +0100, Beat M. Liechti wrote:
> Closing the lid of an X1E laptop under GNOME with an external display
> attached moves the still active external CRTC to other CTL/LM blocks
> without a modeset, which ends in SMMU faults and a hung display
> pipeline.

Hi Beat,

I ran into the same bug on SM8550 (Xiaomi 13 Ultra, out-of-tree board
support: DSI command-mode panel with DSC, plus DP over USB-C) with
KWin 6.

On the first login after boot, the session's first commit disables
the DSI CRTC and sets GAMMA_LUT/CTM on the DP CRTC. DPU tracepoints
showed DP being reserved again on the freed LM0/LM1 and CTL0 (it was
on LM2/CTL1), with no encoder disable or enable. The hardware kept
scanning out through CTL1 from the login screen's framebuffer, which
had already been freed. The display SMMU then faulted at the refresh
rate and the monitor stayed black or showed garbage until the next
DP modeset.

With both patches applied on top of v7.4-rc6:

- first login after boot: 3 out of 3 good, no SMMU faults (6 out of
  6 bad without the series);
- switching the colour profile on both outputs, Night Light on and
  off, DP output off and on, and DPMS off and on 10 times: no faults
  and no rejected atomic commits.

I'm happy to run the same tests again on v3.

Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DP

Thanks,
Zhongyuan
