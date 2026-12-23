Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70214606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=FUt9E0bm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F1F210E210;
	Wed, 23 Dec 2026 16:12:32 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3D2310E210
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 16:12:25 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1b589050416so1850705c88.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 08:12:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798042345; cv=none;
 d=google.com; s=arc-20260327;
 b=kpAYwhkOxSLJMgrQO9/1ImyVjvyeQw+W44yCJTu5xJIDi2B04H6Na4v3jm4wkcpwwB
 rYkkR6oiDANfNJlECUhQq9nTWwZNjQ1w7GZSPgz1LUsc57Zp79w4mWO2X2W09PMhYI4Q
 NMZITRyGqWiH/WnCdvlVQWILppNWC987sQNHD8xb2p11MfE7A6j48bnqebPS5WSWddJE
 kCcu/Aomnyi1/0AY5u73N9zZQ0b+CWxPNwyY6+8gU/RyWC+/LepBHZ+5Sx0GGEDnVWi+
 QCz7GyL2/3mMqwArtUsYt7Z+I0zGZjqFDj3VPwuIWzIFGlSXuR1ojbT8NIJIoWqF5+yc
 Haxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
 fh=JgfTaF9wuVDSkIxhrMqd2b3+LyUaAqLA354ez8KfC4M=;
 b=JiPb/Q9nr+aVvxCzaaGOwpunkSAk0oZvXuhi7alsReTHXtOeE52pWIj8RZtqXYtILf
 fBU5/+KR/hD/j6I/+jS5VQwK9zvOswRG5woJd5rACKzJlgM0Lts51tZncV2iWysDiT22
 3FWPyGBHNDM7Cqm2y7/nEplMSDc/dek2o7fPmqj6ZBDN7tWEJqtcdwfGXUlt9QEx2Xg5
 5bB0uZQlHVWi83OmlpOk8NqS8neiwLMUaq6B2h2EUw6r6oDUK3O+hw6stt3av+lnL47u
 gYJ8E7XQOlP+il3Cct3albmZNAelaemk0UsOyBFzEauPyxAU7r02Es9kFxWUoh+0+vU5
 DQJA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=0x0f.com; s=google; t=1798042345; x=1798647145; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
 b=FUt9E0bmwLW8lwkIxmb+teEuS7slz2h64daMX35irNHahineQA6fuhLG8j5gZU920n
 x1w5ApuJFXmxphLSvac1T5Kyas1EympcABxqoCNa2FPoHdqje+Cd7pYpgSv5dRwSov5U
 jx58G684UZksfXA/DPAhbk2BV/xiSiH/KnBKg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798042345; x=1798647145;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
 b=HHC5kd7YVlAd/atLo0RtdkK3/gckkjfmdU87HJ/sne8XDXUEqXKfT0WERn9gUc2VEF
 FiAWxu8uHFv5fK6JqwVRd/0gR7Q/ShlKr6PFJSqoOgnZt/Tr7hV4KcnByh81LcKWM969
 EmTADeS8G7BE6QBzoxJYaToCNtS+ahKBxsNUvTsVgELX0Ho/dvUIaAOHDee0PpbZscdn
 29nvlpZdxsyz0MJKowIdBSOs12aD7dk0ElzXma4W9VqeH2gOMJbuAkJpBroTtANy2Rzh
 vtGd2mec2DzColeplOOfjyhNfwlhxqr4xrklb8q2frY2P9mMMtR4gtqhUGzA9MM8rtr8
 m13w==
X-Forwarded-Encrypted: i=1;
 AL+hErGVpZ8c5xcGgTO5TeZa8rQlW5P/Ap0k9/fF5dB2LYT+ku3flSbBjcSyH7qCxqx68E2GCzWTqn/iQWg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGHpz1C1ubVXJmeQwYT2phajmW77Ym5t6pEGCMl6U9yAzZXGtP2
 u6FqM6N2W75q404mVljY1ptnTq0BmZdOP81BCrp4awft4hIBtLKIp3NKsSukWBJTXk7EolWmjQZ
 BS5LFhjVf4e10Ni1sCn8nPCQlFUBvz16qAJhwATbZzg==
X-Gm-Gg: AZFdTZfu5MvLN3JO2ZfdTpVOQ7tlvL8nDKkxZBZCEqSHre8vgbqmEz8uWno5stp4SeB
 8zuZE3OcBCPyqTNJPyDTVU6uMKQQPD4w3hyVzCIC8qrxkybjGleim+OrMfpz5rLLKt+WIEn3/iA
 Y8EfJzFBObPzktE5ZlsR1iObqEu8iinUnrSDzg4TMng8HEs07tBe5yoOtm24gp6RTljsiZKdaO8
 iyxBoyc3jiTImOKPhInZcM5LWD3bZ6hfLMxAy39ojTLDd7LxKQ6KjoFf/KT6xPej9EaDlDM1NLl
 c6F4I6swB8wqylbSugzaqopN8zmcIAvrK2rDu5BQg4z1HZ9m9KplHkvTM34hu4s0weyAYrY7Czm
 v5vNawRYJFeI6bz6h228/qF4XnQ5ps+XyzgWaoRBomFDN+KjjWLNCvo4lMgGbgIY2t4C9ab6GnU
 gWD2z3GtY5cYYaR2zN
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1c9b6b6c44dmr4848304c88.16.1798042344856; Wed, 23 Dec 2026
 08:12:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 01:12:13 +0900
X-Gm-Features: Aa3M54qUDG2wurucFOeHrLTuNycFwImecSS21cixb-S2SmWTseVRvUBSgO21yr8
Message-ID: <CAFr9PXk-D4Q=4h0qhzrukZ-R_TZQEZ-JLCUv12hk4ucv5UwR6w@mail.gmail.com>
Subject: Re: [PATCH 0/5] drm/radeon: bug fixes found on an HP C8000
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, 
 Wu Hoi Pok <wuhoipok@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

On Wed, 23 Dec 2026 at 05:20, Matt Turner <mattst88@gmail.com> wrote:
> I tested patch 1 on R100 and R200, and patches 2-4 on an RV730. The
> R300, SI and CIK changes and patch 5 are only build-tested. If you have
> an SI or CIK card in a big-endian machine, please try patch 2.

I have a HD2400 (RV610 apparently) running on m68k in an Amiga 4000.
I have my own set of patches for the radeon driver (big-endian fixes,
reducing the load on the CPU side, disabling any memory access outside
of the VRAM as PCI devices cannot see the Amiga's main memory) and
fixes to mesa.
It works well enough to have 3D boingballs bouncing around the screen.

I will merge your patches and test.

Thanks,

Daniel
