Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2976606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=i5jgDU8O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFD9210F178;
	Mon, 30 Nov 2026 15:13:13 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A13A10E490
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:59:41 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38692f62b22so14878693eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 21:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=archive.org; s=google; t=1796018381; x=1796623181; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wfuq1+MkUjni4WiwB55lFT85mbNDmNSgRDesqnPLnCg=;
 b=i5jgDU8Oun39ZIBj8WX07tQT6apjdXYRsWq9FmkJRwVqAVuFxuVGgyPO9RIOcVrVlu
 GwEHwt97RIpgTcesCAaXC+rNHMEBKNmy5qcgTPqbs3xlCZ3YrbTS5V592PpH+x6i86YT
 TVNGQ5J3dRv7nhGNKEZ+B8MDSa93DDdJ0OmxRC58qlNLx630Gm26u4ltnu8BcYXSUTHW
 HvEyVgtxfuXi/MMlcuZoXEt8dHAbCztmSdrM03SkYGDEnc73T2AdnBzMGLuXyFY/aCNT
 /GscRzaeT6v4mFw9Pw1OR72JHHHBdcgid/HbgdBX7pPrZmUaaDglqJtUp7n33oqBaQJA
 2Zrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018381; x=1796623181;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wfuq1+MkUjni4WiwB55lFT85mbNDmNSgRDesqnPLnCg=;
 b=uS6qb+BaKK4SmvDS9ODBySOnjfQUg89qUMU2oNvW8nH+5riwM5N4GQ/yAo5C4EMDV1
 NVnOL90Qrjt/t0RPAI8Byc9p0IqSbaCiLXvIeCOLO52uKz4l33fLg0u+gkHTa2ovELIY
 dAixooXIUfrgAOPmtcoLV09i4R2+mGkvtSGubfhQsnoIUQSOP4oNrqPh9fiGbQ7FXLNJ
 lJ6zNOVxmEGn+xTfPE37wyWHc0kZtXfMMt7hUkT9bUBWtAMJ4Hq0fSW8WM1KxAof9NIu
 DjVJaQ+QQGVIAw3XidCSLYrqvaArNUZTUIGR5vegAszpfS11Aay9DW+bRuS3Eftlay9B
 cezQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG+re1IMoAucU5XItCrVNTxnQ2Q1Y8+8aoVt5PCpqD5MqML7ZtH3dafjiu32INxc4L8hoD/uwZYyPM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8mKAirUsmfCpTkltVwl+wuNCTnimcW/tPVF6CTRxNtpIOQAQuy
 yYt8A0oPay5CZlR3rcHM1Z9n1AL8vRrnXq9+yPLpX6q2aIS0R1Yk/in/tvEobXgHfQQ=
X-Gm-Gg: AZFdTZdvuUDqbuSrkJfPm/VyIMdk4EhxT9bAqngfsTVRsdl5ZEsslcqTU6VVqYtV/VQ
 YWW0H0A+STOpOBx5NWxVhwsS8wXhIsTuJgOMPDbpz4fVIOx+w1G0fQsL6lElC1aKTWc62OS7L9N
 J5DeqSIJPFWt/n+/IigNIhXoBm1+16Q0gZJ/hv2UotsFK2iB2gl/Y8yveILvDuQ0abI1fd9stMT
 n4SA2LDZr4HA8bBcW+V+Hzb+itp4X7kKaOe9n837o1r3fJQPJk9E8kgiEPhACTsRDt3kegkzewU
 sntKwrELPrRqeAet9DhfUccCGTbZS5J6lbd5ye8vSgDT7t8/F2ZJxpoiXNCqLvsLvQOsuBchnyy
 J65PNBCQp0QP8VjbrTcbHtS3j/FyN9whNmHsEN1bzxYBhowXvol6Bt3Yh6tZnNr7U1zs6RvygCP
 cBLZv1Ed9Pk82cQBh75Z7lpgiaaPEVL9hIAjj60uf2fKK7bgO8iJuISogSK0umghscXXy9wvxKZ
 TVtdOBG+4cHCxZ1AtRYiWdY5tAXARbbCAPg3VuG2S/t3luebyK1+UeYyqFZcZHFP6xAf8SM0ZBQ
 fa8s7Z0osuCzWZDu6Sh8/KOoZA==
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id
 5a478bee46e88-3856c0d0961mr31903512eec.2.1796018380591; 
 Sun, 29 Nov 2026 21:59:40 -0800 (PST)
Received: from omarchy ([98.47.114.6]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385c6830815sm87498891eec.20.2026.11.29.21.59.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:59:40 -0800 (PST)
From: Raymond Berger <ray.berger@archive.org>
To: aditya.garg@linux.dev
Cc: Lukas Wunner <lukas@wunner.de>, Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Jose Roberto de Souza <jose.souza@intel.com>,
 Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Andre Eikmeyer <dev@deq.rocks>, Yossef Osman <yossef.osman@proton.me>,
 Alexander Fischer <alexander.fischer@kait2en.org>
Subject: Re: [PATCH RESEND] drm/i915/psr: enable PSR on Apple T2 eDP panels
Date: Sun, 29 Nov 2026 21:59:24 -0800
Message-ID: <20261130055924.17083-1-ray.berger@archive.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112165956.61633-1-aditya.garg@linux.dev>
References: <20261112165956.61633-1-aditya.garg@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on a MacBookAir9,1 with 7.2.15 plus the t2linux patches. v4
doesn't apply to 7.2.15, so I tested v3, which differs from v4 only
in using drm_dp_dpcd_writeb() instead of drm_dp_dpcd_write_byte().

The panel enters PSR1, with no visible problems while typing,
scrolling or playing video. Idle on battery, screen on at fixed
brightness, toggling PSR via i915_edp_psr_debug in one boot (60 s
each):

  PSR off: package 1.37 W, PC6 32%, battery draw 5.38 W
  PSR on:  package 1.10 W, PC6 46%, battery draw 5.17 W

On Ville's question about matching on the GPU subsystem IDs instead
of the T2 bridge: here the iGPU is 8086:8a5c, subsystem 106b:020d.

Tested-by: Raymond Berger <ray.berger@archive.org>

I used Claude Opus 5.5 to help run these tests and go through the
logs.
