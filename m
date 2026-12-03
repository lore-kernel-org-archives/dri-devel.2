Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EA8606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d8s74uiI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C4DA10E693;
	Thu,  3 Dec 2026 13:54:28 +0000 (UTC)
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com
 [74.125.224.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69F6B10E693
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 13:54:22 +0000 (UTC)
Received: by mail-yx1-f53.google.com with SMTP id
 956f58d0204a3-679a2b5fe87so12885673d50.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 05:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796306061; cv=none;
 d=google.com; s=arc-20260327;
 b=i1WUUGDR4qk3c3MoZncN3bQorzbL4j1Hy02Or8KvT95bmbmLVTtsZ/UnTl1/yXBlyg
 gqEIeLzBGitNxqKBBvxtdw/GBN4tVpAcyVQeq+8GPeVRSg6pVTHaWPI7yp/UQ8eGX/6P
 QKyM3dEvym79n6dqRrzmdAT7ynSHl4JvCoSqkweSQkNlpL/mqPkOp/QWIoqOfgsaMAnw
 EeL3tmFOvY2t7TrFdPEKa0qq6e5Qcn+H5DidMOH78ifugxws3oOm84A274FM+cuEgP8E
 jRWqAXBf0usCm3ff+427tZWvrPi3KpXRQbkMoHv9uzSFGGbfs0P7M9uJCNe7mWdyX94J
 gIYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=sVDr588ih2i0Pgp+VPp/QpfbsOsXtGMqoQZdJqvOwK0=;
 fh=1as9Oefey8gv1UTHzzOZftScfqWIY+vt2SuO5Ewys+8=;
 b=fl8bCZGgvBVd2bi600P6pGJO40jsVRJGgv9abH5w5GdQPJbtDqEXnQduqiKX0gmX3f
 M6+mZ7ZATVL1v7CPOG+DCn/WlvmX2MS9GIM0iQEIlyPSbniLeVRE1OqWr68Um4fwF0ww
 FPcbtSKo+JzIGgHVYjpOoCgkZ8BWY1NeeKa98+tVS7LBuTwut3SsDCMq4rCei2GD79/K
 1rKArAnGImLBYxf70XwtZ3kk1GBHU/hhem2PsDpOiSfHCUwl90d6pM9Luvf19GiGzqU5
 LBtmxrScHOezafjNKfOmU05NFv4KSty2twcIAmETk/WVVT7ZaGEZPfnwafPWyXWZ9HSv
 vffA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796306061; x=1796910861;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sVDr588ih2i0Pgp+VPp/QpfbsOsXtGMqoQZdJqvOwK0=;
 b=d8s74uiIzx3//1yVuaszKZOgMWeQh9NAL2TUt0nyROabPg9smOjJhPb7LdylTglMwx
 luf7XM0mUg/sGeNXhrBw9hlwoHUnHy7FA505/jUUVDZYBkDM7sPmlf7dJwZbLqfT5HJi
 T67OaoLje0/mJgl3+pKRIagU5I+5i1XK2knpk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306061; x=1796910861;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sVDr588ih2i0Pgp+VPp/QpfbsOsXtGMqoQZdJqvOwK0=;
 b=GPI+us0kh2PL9sIP4QvcbbEE4GXtcZj9FKaeXmQ28NHHcqhHVkf+1nAasF3PNAtYns
 GpfUOu8MIbONdEd1FlUBH2WyvrT21dTyG0q8i2GKMbqpDRrB+MVf3aHl5oI2H78gsZeC
 TVdeR3M1eUzUw/fJ2DO+9pwxWJtYOQ3GiMJ3zHs0P/uyAVjhGeUHFuVgN3J7KASCuKPC
 pnWc8b1h0/HMPN6RAWD4QIK5Rv2XweXCpt92Eheqw/gliFKy+Ha18f5ofT4FDWSW2ugB
 zSMqzakSMJydJ/xgNidiVfxODMINBS8G6IfICzsDfMndWgRr87vbLrJRM4B7OwSS+3l1
 lPQA==
X-Forwarded-Encrypted: i=1;
 AL+hErF6CRJ60SCXJ2vKVxvIb4EaDEXm/dnTA4tCVez6PBhdGOVHwCzwyY7auII1TJjBZSibLv7eeSNVX94=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+TGhML8+i0FcCDHILDOQZQO1IZahzAZFub9BiNuidhVZQ4k0gT
 gWBZpl5kxx5OYFJ523gESz2mBLGKhDCfWIwT9yNoVhwBRAPUgFyS5LzhPExqexXSDjC3S1em2Zd
 V2qIon4V/ZmUKwYnUj/2hrRy8UBz2/yzJnNpBSBGr
X-Gm-Gg: AZFdTZeYQqJpfJDlV9BLQ4Jg/Odi1BzSng+HC0ZEyGWEl7jehNCAZ8gJMWPVTY7GMtT
 DebuaBPApI3pxLzl5a02/gTgzApCEc3o6JY9MPMhNBjQksorOXgMLSNe1hOYAfLjyBqd5mwNyyg
 p78HA8XWply2ofMzWPYnirKNFRpdO08W8ltEcp7vX2QTWRMdz6Dzqudw0J0yIJvKfXkLwq3oLM+
 D6AK059+1pltgLrlCYikbzO+D0piCzuxpBXkfxMgndEDVMByaZCRcU0zQWIwAiY4iBlwVSQi0oT
 wVGL16dMHaxcR3IGCFlsuAknATgHJ9PObna2aF0uaaejH+1IE9F/arYwXW8D7wk0cHYRDWRMERi
 wq2bQdakUiryHC2PwIkG6WfABJFSuIc2KtlFSMA==
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id
 956f58d0204a3-67df44f731dmr20038906d50.125.1796306061288; Thu, 03 Dec 2026
 05:54:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-kbug-l955-v1-1-54b0fdfb7a63@gmail.com>
In-Reply-To: <20261202-kbug-l955-v1-1-54b0fdfb7a63@gmail.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Thu, 3 Dec 2026 22:54:10 +0900
X-Gm-Features: Aa3M54oS2L8Chagf3Eq-0S0B9Btbjm3ntXk5djya_z3Y0XxMQ8wPgpX_tIg8rKg
Message-ID: <CAGXv+5FrSK8Mz9k-sL6xzm100Ets2Pcu4=8ZYVTsie8wjF+ZOA@mail.gmail.com>
Subject: Re: [PATCH] drm/gem-dma: Read vaddr before dropping the object
 reference
To: zzjas98@gmail.com
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Benjamin Gaignard <benjamin.gaignard@linaro.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 12:09=E2=80=AFPM Zijie Zhao via B4 Relay
<devnull+zzjas98.gmail.com@kernel.org> wrote:
>
> From: Zijie Zhao <zzjas98@gmail.com>
>
> drm_gem_dma_get_unmapped_area() reads dma_obj->vaddr after
> drm_gem_object_put(), which may have dropped the last reference and
> freed the object. Read it before the put.
>
> Found by a static analysis tool.
>
> Fixes: 62a0d98a188c ("drm: allow to use mmuless SoC")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Reviewed-by: Chen-Yu Tsai <wenst@chromium.org>
