Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F5A606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/Q4ML78
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1169910EA0D;
	Wed,  2 Dec 2026 13:08:36 +0000 (UTC)
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com
 [74.125.227.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A47810EA0D
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:08:29 +0000 (UTC)
Received: by mail-pj2-f11.google.com with SMTP id
 d9443c01a7336-2f14dd53363so11526315ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 05:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796216909; x=1796821709; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
 b=x/Q4ML78MEu4hdx2FcHlg6pRPYjtyqI6S14nQ7sxcgWE8/DJZ/58Ees7I9UQQn8qs1
 O/ZMHPv2Nau93DpV3y6l5YZ9ngPELHBDgvB1UFERCr1fgQUi38cEibvMz+KgIl/YdBnh
 l6L5BxfW2kYLEFqEKTiF4tLloqdVXqIg9SSj9EY5Q/vJD1bR9JRAIZPyqZxVKehYHWpN
 M9Yvj4QLVoV+ert6YOgxwXwfjE45Eb7Jo+e7NJcqrNesGvA2wwerQ4eWukxpEC9lK4UZ
 G03R6XHUSY88Shcit8fR14YnHgz7+1yZiS5xeNHOZldVl3PjWd1KafNFTB9fBuHb7EUn
 tGPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796216909; x=1796821709;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
 b=VD7SRZFhA7sBHBhkD86Da2EOZgOGhYt4XV0hS4+mYkjbxM+Z5n+Xg9jUeU+dVERwNo
 LnTJBs47j1WjY0tcJaJPfGunQyQT/FHUoFwQhzwTID6Jsaz+XC7u1hJIBkZpP9Z19Fi7
 /yuyxSMiSYfnxQ4Fc+3hBrP64BbRsq2iLgUHmGLVVDVwSMeOSQuCARKBO1f3DoPnf4YA
 y8jdkSTHHH3tAgSHEdg0nXpyNABfOw5d4s4OV7tNtYS0xbu4txxvFtibryyt7vAZuTzV
 koIcF3pd1BafXY1BHCAG8u6MXi2jJ+G5d3VEF8bUFOVx3k53McH74X6kSIkIyUi4We0J
 FUyw==
X-Gm-Message-State: APuU4Z9BNI4wQT6PwlT3VE7JibAvznUnHisANEveWcUpoPFsczWQlQpT
 VG0V1pzubQjTGs22W21LnDNvBlQAzc6CYGb4yhw/ZxfbmA5IMZ2ffNsM
X-Gm-Gg: AZFdTZf0lP4DrkZR2ycsDWz9FkiByuZwLMxXqByaB+PLLWkTulOM+MGe1GBjhYllv2q
 wvFG41F/32kAk5yFQAQ/f0vFuGy55BARRsILHyBZxpC2fNSYb3yKBlt/Ki9zhoKdlZNBoyRP0Y6
 JB7h3duxd4WCRlcRIR4fD0BhktyUQ9ogBNCSwba+IIBLHIVJ4dWuLwLFsuCHw5cQRQObGsojsMG
 ZWVwwJ0VswtpwpyuFRLq6Ogo8LBcG5QOBCp09HFpTQQsFJULF+UMXi25f6nF4HwtWjTImRQJ1F5
 QydptiMRrJOxoTiVZO+Gy3FI90EvZtUsLmqp/1BPgpab23q979P7aaX45ZqNFhxfT41zZEJ2Nxp
 x1OgDFi1nkTKkqmdqF3pkhwAn5iU6Un5l0g2qlqNShIqYKoAN89HloabatyMQ3aHIaQ/TV5B2tM
 cOoSOL5p2g8wf9tKODLESiq9dtBHdEZiCGBYeCXep9EUiDK8SReFeDA/kXAW9bEHROHrlge/DJC
 EJe5biuJ4/T7TfJ6HYMDSxdJna5WyZGK+h5JXRi0cwhIgbSzrT5nAUCx0QCtSgTHRTyO7wPJRN6
 iJotUr6GK/03pr0BfQFhpEevxQ580kunCUU=
X-Received: by 2002:a17:903:38c8:b0:2ef:f555:6312 with SMTP id
 d9443c01a7336-2f03f20362bmr481784695ad.58.1796216908958; 
 Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0742996aesm169976705ad.11.2026.12.02.05.08.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Date: Wed, 02 Dec 2026 21:08:21 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 13/16] riscv: dts: spacemit: k3: add display nodes
Message-ID: <a6ed335e-dc19-4503-916b-e0e02b5120c4@gmail.com>
In-Reply-To: <sashiko-outbox-239604@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
 <sashiko-outbox-239604@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 12:48:08 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: High]
> Do the clock-names "edp0_pll_pxclk" and "edp1_pll_pxclk" match what the K3
> APMU clock driver looks up for the eDP pixel clock mux parents?

[...]
> Because syscon_apmu does not have a clock named "external_clk", the clock
> core cannot resolve the PHY PLL parent for edp0_pxclk or edp1_pxclk, and
> spacemit_dp_probe() -> clk_set_parent(dp->pxclk, dp->pll_clk) will fail
> with -EINVAL when edp0 or dp1 is enabled.

Not a bug: the names match the clock patch that Jerome Brunet applied
to clk-spacemit (see the cover letter). drm-misc-next does not have it
yet.

Cody
