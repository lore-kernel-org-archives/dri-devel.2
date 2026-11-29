Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2388606A32A
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 06:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Gf9v7QLl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3A6110E18B;
	Sun, 29 Nov 2026 06:05:35 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27F9D10E18B
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 06:05:30 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-3863db981d4so13313157eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 22:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1795932329; x=1796537129; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ixa3J499RPYt6nfV1ndjYnkkSyWHh+lI8F1/qFq7u1g=;
 b=Gf9v7QLlAqD/f60fvLVfS6YMPDWoZU49pl4hW0QCeSuLGm/dY45dcbliuZ+P3ksnKm
 kqT8FNCVjE9HdoRd2ozDmdKF1vNTzLlR6PG5JkdcUlb8FicOzyWNRK7DBx2UcMkz3y+r
 DIKQBV7XM2sCOT69qZatFDBjWDoI/rmF0LEeA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795932329; x=1796537129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ixa3J499RPYt6nfV1ndjYnkkSyWHh+lI8F1/qFq7u1g=;
 b=CDZ7YyZ9uc/Bt/RkAZDFpfgLju8TKB7zqSWMpcSCoCcZhcas/S/20no9OnFvaT1Yq0
 9rOE+rr9yM5pGxtIlk7DMIlPEtMhdeebRZv6VA0VK2E7yQ63XUTHLxU0ZIOohjGMFRto
 /xPLd/OnLAfb+VnMaV+YQvVb19FseZxiKmAMRa/APnFOBPft/dqdKLZI5PUcLmlbQLtL
 LNgO2uzBLtdrSWcDSMWQ35rEFNjM+y0PJESbFC9Cq7eUwKaOxZZLV8huEECG8dFWlqsD
 T+joJEx4xB42i6N/5q+ax47E3TIXgRlCTRfzuKDekkX9z6+j1nwoG+/Cddb1FprKy9MK
 hKwg==
X-Forwarded-Encrypted: i=1;
 AL+hErEWS6Cu03FwFlR0tp52Je3TrsnJL8ppo/YTHR3EHG08dfK4dP03jB5RN1twbUMOdHIH3Y5HwUKR3H8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8+tPjdEXhIwWS2zmQyD3buj8T46PrD2dq25xCO+5Vyq2Lx0Qi3
 kyg16LhMj+Rum1Y6kfbRtgGtQy8TpFqYZtssdoIAfp5KpQOiCZ4rdGfReAIddgFzeEM=
X-Gm-Gg: AZFdTZfMNzkU+5d7YPEFlK2S+t2+j8Z6T65iBHVvvwpVvtS6t2M+6pfHqZE9xm3npxP
 IXP9P8bi4FMw9ziOvsN8gBB6gcOdhp8yzrG3ETTXNXisBUuJdQt81k6kvja3jvlT3VSug+i8Rrk
 DaU1XKnY02Cq9ePwLb3jK1JaChsccKWNC/W02ijeNGanJowPhMJp+fDUSvZal6TAoWfJR3ec8jX
 R2A9pXEPRZ0d/fX15M7tNJ+qKLa8M4lCyNWQ/abDW3+pnqfOAExBt5kMKYlQgoE5deb56YZ0X2D
 7Mevlmi4eFU3PLiqe/mUesmZe47HeebBzazKxoZ2R9PmdnnvDbxMqs/UtJUg+NvyZJ9x0mwQCWL
 1UrF3HnFP51ZRvKKhozDjTjHoVpo0XEyDAtRdZLbZ8ijLEXNE3422tt9Xo8R4lDqjHfkS4eaJzW
 FgPmR+3r39WlxIae6MJca+gGs6FBKAR7c06QJBIaxhWSyTOBkOOcqJfvT0d6rcd7WajIdnaDanS
 KNsL1NQ7XBGIFgQwZbqSwMkzn1vUgoUTpiYCN3zLvhP0c75T/V+u69CCS26b8iwCUZL0NMzo1jr
 rp+XpkrYVIkpxCP7j6r71rUE7Kv+E3921GFlnYu1Y0VnsPz0YaT2pU6fjdkmAw0xsRilvKEUUD9
 kalqq7tZAOR31Hh+7aE3/t3BLwhJAO6bd5w==
X-Received: by 2002:a05:7300:430a:b0:379:7bb6:9c4b with SMTP id
 5a478bee46e88-385717083eamr35774033eec.39.1795932329288; 
 Sat, 28 Nov 2026 22:05:29 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386aaae4960sm56345246eec.18.2026.11.28.22.05.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:05:28 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Bilal Hashim <AeeSec@126.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: fix UAF of rocket_file_priv in
 rocket_gem_bo_free()
Date: Sun, 29 Nov 2026 15:05:19 +0900
Message-ID: <20261129060519.1661679-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128140353.90-1-AeeSec@126.com>
References: <20261128140353.90-1-AeeSec@126.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bilal,

On Sat, Nov 28, 2026 at 10:03:53PM +0800, Bilal Hashim wrote:
> Move `mm` and `mm_lock` from `struct rocket_file_priv` into the
> already-refcounted `struct rocket_iommu_domain` (which is held by every
> `rocket_gem_object` until `rocket_gem_bo_free()` finishes unmapping and
> removing the node), drop `bo->driver_priv`, and release `rkt_obj->domain`
> on the `rocket_ioctl_create_bo()` error path.

Both issues have already been fixed in drm-misc-fixes:

- commit c3fe8795ecd8 ("accel/rocket: Fix drm_mm UAF on close vs in-flight job")
  https://patch.msgid.link/20261101073700.1261966-1-gye976@gmail.com
- commit 90035d3f26e0 ("accel/rocket: put IOMMU domain on BO creation failure")
  https://patch.msgid.link/20260708114354.753817-1-lgs201920130244@gmail.com

Thanks,
Sidong
