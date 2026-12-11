Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A28606A327
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbA+Sigp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C213810E3D3;
	Sat, 12 Dec 2026 09:31:56 +0000 (UTC)
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0FF01133C3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:32:59 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b4c685c751so7214797b3.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:32:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796995978; cv=none;
 d=google.com; s=arc-20260327;
 b=pqoKB6EokGWbvTcAucciM5nr8hmO2kC8MZsKAMqQWvdXP8EuXQdWc8mPJ6KZ03hvl4
 +MrVZcw+rzozizojbG2Qri7z9Pe7Sn+b7EA1u5sfMWlvRmZYUpO120loZ6QLE9vBTeX0
 ZRfjSqa+cwwWNF/1c8CZE4l+J7qaGTC+fWRU/IMChUwRtXCxd30h8mgtnveC47oENAoa
 oVaC2R9grHzZKlztNd4m6cyHkuATT5xU+4EgrbvmzqrlXpRrHm796HfTwi50v3VKux9w
 As60WTytlsNb8NcqgR9iOEVeXfCtswfiPHuiYnX/aUvE6YM4qlyAJxCZi3G7iX5GX6Is
 kfTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=lsiktFzkUzyHUsJAlKL7VxlMOgdY14LhkUit8weQQCw=;
 fh=nektUmKCowN1DBYAIckAqGRF0C3yGUvjE0ULCXQoOM8=;
 b=VMb8AJDoLblYoAa7+Y0jPzE2zovBEjUMqpRhLG/YkOTEuyEwcIxIuBri3RklTwjpZZ
 iN5fPNb8ctW1lSvbElPVzqofsf7VwkGegdVCDn8EzK+zu1YX5h2jNWt65+hiD/WPRDs+
 nalCzR260RmYBIt3Is4SHCICiYt/tc+ip2hgrNaM+xh74mJFgcmEx+ZAuCHFbhb08u5Q
 uT81byTcwOTR51Sewq7rrf0anJlhVIopHFqAjvaRhAA6oD2wo8UreqskHN3/ATpGRDnW
 9P+eBKd9MBZF94c0sn6zJMxS8Uv+iB0QKI+QkO8Q/kvCkMMl5G3h3lfBss9MDw2Jk4OA
 DtJw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796995978; x=1797600778; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lsiktFzkUzyHUsJAlKL7VxlMOgdY14LhkUit8weQQCw=;
 b=NbA+SigpMZB6v2CO7S1JulUnvoyEFsLNqvODCGegU9knUw9alpew50lc68mvELu7fA
 IvVh/rRJat7q/r8wqq3ex7GqcgZW5bWdYB+zhgQ6IfmV/fzFqhk/3k6ZbuAz7ahqUVqg
 Qmv+H+O6QMZ5YllrsrPX8MznwJ/uRvqv1tVZQrba4U6RiVtT4qElR7XeHqIHnKx31qS9
 OhHhT6GVXuKQzB8jzitR5WUYL2XMPyTwzrjZHFHZxU1IO7A2Hsg4SQ0bw9GwKwjmdN7x
 2czBlSjQN4QP/6o7VsmtA8X5ycbTEdLZGM1+RYkpYWC5KOOZBtvCGDa+UoBiVEqokDre
 7ltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995978; x=1797600778;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lsiktFzkUzyHUsJAlKL7VxlMOgdY14LhkUit8weQQCw=;
 b=Wcb5FAhEGbZA/uEZ/2hbSOiCQE1MriWLm2xHJ+SzruGdu+qkO/bBVGkKHwhLUZVbyE
 WNl9LVhh6LP25nHaCyPufSOG7o5sfJZKNiuP33N60CPJgjKHeNR09DVWGMjQ3YB+FmWz
 MQFQwBA3UW6ifWMcptb/DuNiYW20UEX4uFuTp2KSAjHmsOx2Tk4qWcbljXRYL7LljvuK
 f0K2DPSDIypmzTUY9hM7dbsleTGd4cAf35kt7vkOz0k+43RP7bPth9QU+XIufCTkRlhT
 KX0TClcRoJfFb5ZZCG2pHcuT8gyOFnSZt5lha5O+3vW7Y/UD7iVRJBkH/eVZTk6o9sGx
 dMlg==
X-Forwarded-Encrypted: i=1;
 AL+hErEmhYoYsSkTbbBTgzoOeb0v53wSrQ3VS0cwlS1tvlEZrFXJiGC1UvV/GDK6iPT945VtLIqSbupsFbU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHpuQm/C59U6+2WNP5/PIRJUWsEW4pLDF3CtQ3EA5ApUnHLHu/j
 sNiEVruGeVJssWJKDwR3EOfaNAiXrsrM+K6IHHJQmfWhtpgsG05DttVV2/chC+RNBPvPX5uNDvX
 Ue0+9UJk+wINcSFNjTr0w50U+eD0LGpI=
X-Gm-Gg: AZFdTZcbRX/fMlijjTbLPFA2JEnsxfvX4GeloCwfsj4/oR0AsXgHT74AQY/dFMfomXb
 HUEjJX9uec7EVTLqytZAIYxf8hkq3TBzjuX0CLvxE4ObcW1ZX+vK2FGjpTjHNVpaewTdfMEFEeB
 Obraz7DfPChmzwMCD4bpvvb4XmlcdiEpkWOyCtz51wslzG5u74GhyYFbPGOFhGjjec2xq7S358C
 d1BK/q2eh2ylSEuVxjm+l1ZgsKOtR5+xQua2f1XWhCA4gnWbEq6GPn1H/+CIStAkIZOUYWOc0ze
 MPXth2Yr0tjB+71FWQKqQFUK9jv/6D+LHLSCQQ7/0s7rP+Mj/StGx9BgoDeiX43dA4k3Jb+TO1N
 Zh5LnPmPyEdS+KmjHKv0QXiX6XZU3b8inMIqDGw==
X-Received: by 2002:a05:690c:c4f9:b0:8b5:f6bc:d6f8 with SMTP id
 00721157ae682-8b75eacb00cmr14193127b3.51.1796995978600; Fri, 11 Dec 2026
 05:32:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
 <e51fdb4d-8cff-43e5-96bb-d10919869cbb@intel.com>
In-Reply-To: <e51fdb4d-8cff-43e5-96bb-d10919869cbb@intel.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Fri, 11 Dec 2026 14:32:31 +0100
X-Gm-Features: Aa3M54p_DIGLpqTPiorntcOVeOz3U1qhUbeXA-wm3u8_qVjN32zrpgC-zhiTr_M
Message-ID: <CAMmVqTHDgtA0wS5_VdhtZH3fGytmR1a1H02O=oX+S-Pw8dY4OQ@mail.gmail.com>
Subject: Re: [PATCH] drm/xe/pm: Skip flat CCS TT eviction for suspend-to-idle
To: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Lucas De Marchi <demarchi@kernel.org>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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

Thank you. The patch was based on mainline v7.4-rc6. I missed that this was
already in drm-xe-next. drm-tip works well as well. I will send the VF
fix on top of drm-tip.
