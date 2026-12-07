Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E2A606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDczMYW4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECD8710E60E;
	Mon,  7 Dec 2026 05:25:52 +0000 (UTC)
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com
 [209.85.222.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0469C10E458
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:25:47 +0000 (UTC)
Received: by mail-qk1-f169.google.com with SMTP id
 af79cd13be357-94961d90b79so296716085a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 21:25:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796621146; cv=none;
 d=google.com; s=arc-20260327;
 b=TvVP5aYf1BPDavVbAPSYL/56E6e94y/720Yf62IUuz3ZKh3uXRvUMAQ6kWPbVu+7Mf
 v0lqJAyEMXWDfHewz0wMsnlCE2lsU/ie7Tsoh2zxgftCjuNy4bWZic2F32T64kwPOAOJ
 niaf9MTrrlE47r4PC3jm15Ko1kAjOkbJXfm80hrKrc/xj0ui13lp/09AddXHoD8A+2Tw
 SNsIC//ULlbnwBYeRRut4CEXRikgUupJxJtD7LuZfqjMh+uGswGl8037qJAKFhJUOt1+
 0CZ015ALSBnbur1e0nCIbQMlInUxiDuYxhkj6sQdgSsC8j3wbe4UJADxb0zluli4eeib
 F+Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
 fh=ja9zLiN7RCt2z45e6W1mS15j+sQtlw65tK966yv1Kvg=;
 b=qU1POB2Jf35y3z1CZOpnzBMBoQp/x7b4Ezb1Doq16TmFKjeKeDfHN0YAFPcNDsfva9
 c+nDUKKj1lFnPtgO+w3dTi9vFljrSq7twlZxZ0yHUN+U5bNZ7vgvWrQPlxF3suJOHI1y
 LyG1oM13F92RUhnzX0hLv0Zaazae5yxjldG4v7TvFTmKFY2JGiiUenOJ47IMr90L/CCL
 5dgkT0lC9yOJlI+FgGvj9tuGyxOemdL0h/37/wBSriTxjQYYl98yWH9X4w+NXzLbJR/b
 oE9J5tcMPk/kaTCCG1wZenba6L2ThqUVtydFCWD8Z7KvngMAx/YuOeCFF/+MiD2TDj41
 MLxQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796621146; x=1797225946; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
 b=NDczMYW48gYtar2MW2pcRo3xOyVU93f6hwpQpTPabfSO+qxy0kJ+ZilXVL6JN+Dysz
 btZEVUAEZ4ADEgn04rukW9eNf6qszM3u9PNyPWzSAKdC0frZCfUjS6fIILfS2nlQsQvb
 PETDNfKjALbVZ2O7yd4FruMIFA/0pJLjzisUjIlAkJFpJRgGJMczJwWQwOaHJrbU9art
 ZisSm0zLSr8EU16pcdXI1/RsT3sIYyugIRWYJu7Gwz/KH/SgdinInCGm13XkJiqwKqQX
 nVepRzEwHRk0BKJrFdOiuaUijRbke1Y2GRm8N+CGIFBs6f1jvilqYQsvhWCXui3cWigQ
 xfCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796621146; x=1797225946;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
 b=QBQ1Sj7C8QwkkROwBl3JSqKaOFP/gT0+1DuP+hbgM9Na7U2xDCQ+TPOKnMPTdi29iw
 3K3kZGrKhJ33COh3etMqGYIsMxU7IyGx+GYXifsqzsv3tUVAYtxQl7crcUG0y+1gMl9H
 NQtXydhtepp0910bpdxzvd6jHbCgM47Ep2LLmeLOl6xWKwfdJoDWP77Q6+SokvUK3W4B
 +IKUUxDtQelpx7DMm/XDv7TacSYANIA8rx5Qob/riAsIl75a//FDAzwmC+PKcnt+uXiI
 ly4QuoOPh3shbiStRaxQgOkM8ypLUnrEME14v2TK/qOH/WLC8YgNCbm1mNWxNYT7PRgB
 KmKA==
X-Forwarded-Encrypted: i=1;
 AL+hErEqS+FVeK8oT9PLSTTOW5jxD9sd2IxFpQ7t5G/UPz1Xd9ANbCWErBZr29NvLIwjyKaKXYA7i4P5Btg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9cFe2QF09ZAFpXi761zk7D3s/dkLWDETn25us3p1SF67oD9Epa
 JThlE+TNM3Pl8pRif5AibSKsdyGf9GnrZOv+yUP6kpxcGtbe5DVSCkt/0qekA3e0A5Dnq2UNOO5
 r0By3e3NYyBhh1hp8zoci5MnaFgL9GNU=
X-Gm-Gg: AZFdTZdeIy/z12UgRKqor0bXkb3Ch1uwldUJ02Tnzp9S96m20S3vfO1rE7/K++KI7a5
 DW7EhnbVlG01c0QvkGIkTrbGWUex3sA9brqXWGd7VRmBnNF9If2mgnGPJPRnjum4+jpwQGPPXkv
 CgL0Dm/rZplCfDStXTkMzKWZY9aFFJf9dGO5G4xVCuf+NiYByZORD51ZWIOqtdqAyTrHXhMPT4n
 eaUMVzF0YE7+UWgPgOsYlHK5ue4Kyw2jy+am0WscXIEn6kLtE5AAW6hp+jDt3IQVaTrr2+uldV5
 gWKDSOKoBPMXkAEemT5kuwmWbDYhlUMx/AqdxRCZYlVI5bkQWSPriSh8udUuqjvzkYXYFZVFGz0
 CTJIOa/LXvk47gUN12L1WwGDMuweNVEf7AXJJy7hlXL40IkYYTZadICdbgBSducsTG78u9LO8B6
 zG0C6eqWu1oPRp5q2Ko2CFZw==
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id
 af79cd13be357-94a82f1d96fmr1336082685a.61.1796621145889; Sun, 06 Dec 2026
 21:25:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Mon, 7 Dec 2026 15:25:33 +1000
X-Gm-Features: Aa3M54r6snorlJU-2Km7Hn93b0ZxWeFnQlJ9ROUB3LsK_XsDSYehHrZmWBUAqUA
Message-ID: <CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com>
Subject: Re: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, Thierry Reding <treding@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 15:26, Mikko Perttunen <mperttunen@nvidia.com> wrote:
> This series adds support for the GV11B GPU on the Tegra194 SoC.
>
> - Patches 1-2 fix GV100 fault decoding.
> - Patches 3-5 address programming of non-VRAM aperture IDs.
> - Patches 6-10 update CPU coherency setup and allow use of coherent
>   memory for USERD.
> - Patches 11-13 are related to GV11B having no CPU-visible BAR2.
> - Patch 14 adds the GV11B chipset and MMU configuration and lets the
>   Tegra suspend and resume callbacks skip devfreq on GV11B.
> - Patches 15-17 boot the ACR loader and PMU firmware, and have the
>   FECS/GPCCS/GR setup.
> - Patches 18-19 complete the Tegra platform configuration for GV11B.

I started reviewing this, I've pushed 2, 3,4,5 and 9 to drm-misc-next.
I already had 9 in a local tree for spark,

I think 1 just needs some fixes from Sashiko for turing if needed?

I'll try and get to the rest tomorrow, I've done some of this stuff
for Spark as well, so I'm trying to see where it overlaps.

Dave.
