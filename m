Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF23C606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvNLxE7E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8759910F1AE;
	Mon, 30 Nov 2026 15:16:44 +0000 (UTC)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EBFB10E1B5
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 08:05:27 +0000 (UTC)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so6173823a91.3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 00:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795939526; x=1796544326; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MAIvp6FMOlhvgGy4bWzq5uPAJ5wGqsn4so4AZFeoHXg=;
 b=AvNLxE7EWgHXva3V+xA2sfQxj9ncsXPgbqfGrFGNROPO+l1+Csu+CUwH7waR/4zyoE
 crPG2i7U4Qofyv/r5HCH1GIvNBoQtF4Fey6vDPILWRypwJy5z6RBcoI1Tb+pHG/TV+wS
 h5f7Ir63mYS4vcyy5Aw+7dzCcTshyAbKdQogZ1egSItNTS51XQuK440tX/pAFQNOntdE
 2RaLXn48FWLTBg3i5B7gfmbYzsxGOq6fjQn4AJdNo3Er+FwFcYVi9YDOO0JUSaux0ZDD
 YmXpLT0I126BGOyYUhTF8iIGSDvK7BqJJ9Y+gXyWJA5N72QzhuXp3PFLhw5BRNMlU6XZ
 Zugw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795939526; x=1796544326;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MAIvp6FMOlhvgGy4bWzq5uPAJ5wGqsn4so4AZFeoHXg=;
 b=xLr9/ewImt2hPSKA8r/UuCR8A2xzhGrLkk/Lr7WZ3Q/RlpdzZU4Jrvjn1MQuiyS69W
 8kwCsAEyqkhvkfpNYyxxE/6CJpDNwi83rhHLniVZZhSIBu9o+qRo4PhmkBVuCAbtD3JK
 HEwcZVCBFAxA+R7vRJ3qupjR47bxYfuuPEjT3IDk+oei0xd1efQJzmAbYgwdiG7Ye9Tc
 1MDLOLi1N0Il09P6Sl+B1+kIqn3P58+kmfCj7utiehMFg7ybhzDaKaKK1OkEsXz/8kZ2
 yXEnEGfrqOyGdEF8BwGh6uLvAbeiZ9qf0LdAFRZunW8V7I5z7vCalBTjl/8XsPQhwOGa
 bMMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHUv9u1M3ekYHXd/BWz06FSVWkmcrHKzDLRogP7iCzHq2aaqQ2V6iuMOfOqU6YRp9MuQgh6frsrpvc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/UbhbaLDzYaU0BBTUxp0s1akIyz+UPF32U2ySNTop/akUneL4z
 UtnNuA3XOsgw7ZNd+AquWJhQWm4KT9Q6fXj2wWxGjPI5FyVJ3uHHbRsX
X-Gm-Gg: AZFdTZd78WOF/k15szldTK53XkClgil0hhugwhT6OgB6KmPxl+OhCLIbl0KT/sqBpAf
 3vLg8ywMKpxcZ3gLlOstJrihv1mFZPt/0H7DfEbDhLPIn7VVQMGKpQJD9kgnX7bcbiA4ImmMDQY
 rGmWsiCdmsmxb2Grly4Xxh+5DCU2tazWlBk3E4Tlrj5HoxAP8F+tzsWrY/sFMBmHL/PyiOHXI4x
 6aF/qKmRC3q7Ir9Hclne7+b0WcqCUQREYDEhN/FGNwJJDyt38t+WPE4CLI5z3IfD79dnqQ0TS5E
 BrChLI2NDGCMosurG32FAFjBsO1FEYpY+AxAjNaH4Kl6Z8PasF0YGLliTsKYJ5frrTJd5tHoQrg
 giio5ay4ATR5EWpAoWT/zK8YEX9al3RtUUrfvrvlbnKgAzRtNFE3IwQtTGanLLV6J7qApa9S7Bt
 7CiCjv55Ul+PJsgpzpzHCDUXxPAO1yzh4VGKwnGzXjUBuahyMPiEbNTM/y/NowIl2y4RVBNlHzU
 gSHUmG1jNWV/lrjRZl1n2XGfhuLwxTji9ndjDaC/li9xN6KKnHNGVdOo2awMkQON7Mpx9b56Umz
 Kyl5+Gn2a+7kui/T2X2YdTD802bEEotITjpIFH7IuHyGSlLmT5cGvy00HGz68ULGRK287HV9x/g
 KJOHCmLs=
X-Received: by 2002:a17:90b:2f8c:b0:3b0:b556:ba9b with SMTP id
 98e67ed59e1d1-3b41c9b227fmr27754717a91.23.1795939526358; 
 Sun, 29 Nov 2026 00:05:26 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-229-10-180.dynamic-ip.hinet.net.
 [36.229.10.180]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad92c07sm47276017a91.13.2026.11.29.00.05.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 00:05:25 -0800 (PST)
From: Roy <rongh7426@gmail.com>
To: Aleksei Riapolov <tsbol@icloud.com>
Cc: mwen@igalia.com, mcanal@igalia.com, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/v3d: Fix double free of the sg_table when a PRIME
 import fails
Date: Sun, 29 Nov 2026 16:05:21 +0800
Message-ID: <20261129080521.784813-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261119144339.43896-1-tsbol@icloud.com>
References: <20261119144339.43896-1-tsbol@icloud.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aleksei,

I hit the same bug from raspberrypi/linux#7504 and sent a duplicate
fix before I saw yours, sorry for the noise.

I tested v2 on a Raspberry Pi 5 with 6.18.39, as an out-of-tree v3d
module. My reproducer fills the V3D address space and then imports a
vc4 dumb buffer. Without the patch it oopses in dma_direct_unmap_sg().
With the patch the import fails with -ENOSPC (20 runs), and bo_stats
and dma_buf/bufinfo are empty afterwards. Self-import of a v3d BO gives
the same offset (1000 runs), a vc4 buffer imported into v3d can be
mmapped and read back, and the igt v3d tests pass (82 pass, 2 skip, as
without the patch).

Tested-by: Roy <rongh7426@gmail.com>

Thanks,
Roy
