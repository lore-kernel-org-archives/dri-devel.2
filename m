Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7552C606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kde.org header.i=@kde.org header.a=rsa-sha256 header.s=users header.b=HNKMvFWz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAC0F10EC55;
	Fri,  4 Dec 2026 17:36:28 +0000 (UTC)
Received: from letterbox.kde.org (letterbox.kde.org [46.43.1.242])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E09E10EC55
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:36:22 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172]) (Authenticated sender: zamundaaa)
 by letterbox.kde.org (Postfix) with ESMTPSA id 78104324594
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:36:20 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kde.org; s=users;
 t=1796405780; bh=tuVKGRxAJS+ruvHQZDmUO50UAfqoAMvv+jU99uwl7/A=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=HNKMvFWzOCUCeXuR+o1oQbZnI6Q9ecO4shOD7Ija56ouVv716hkSEv5w1knDIY0RT
 FWwd/SpztdpwnCF90SK3gezUGYY6PG1f1XGamsPorhCMfdmoStZdK61fVmdCvo4UeV
 +HC1pXpd6lIQvjDybVNlKUaT9loynm2ThD9i9nTdJUrkZm03pUF951IfvMCbmBTSKu
 wv8+QyNHfLCwMXPpjCHbAsiiLJJoN01T5Vbb1ErvPglhBQ94PcVt10dbaJRDgu3o+H
 NnL39aZA/ArR5iyPH6HUGbXOA/1DXgfNipAv7uhiP4QGyXxMBm+5BA4uzdCjWZe1B4
 v2fYeJ/HwZy9g==
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-55e297d7a51so8603861cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:36:20 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFb+gQBbbVnp9XW5UXuEnykHWUX1/CyMkDoLy/ej6lww5zrXRXCQcfY76+r0rEGX7k+YXovI3NGUTU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9dk2U3xbbgK84hrEY01G45s/fVyoqqcqwoIM0CA8nE+1v/V7ma
 FFg2N6n54bT+phTQP8P0mZ7IkK+gJ2T2QvtKoPMYJgxSZYOBqNyErob+gKxDc5vZAwojyXV/nLf
 lWRyaVm4clVsF/K+skicMFEpa6GYl4sY=
X-Received: by 2002:a05:622a:1aa0:b0:55c:e3fe:1638 with SMTP id
 d75a77b69052e-55e3897ec41mr40800401cf.38.1796405778941; Fri, 04 Dec 2026
 09:36:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124183532.1335786-1-mwen@igalia.com>
In-Reply-To: <20261124183532.1335786-1-mwen@igalia.com>
From: Xaver Hugl <xaver.hugl@kde.org>
Date: Fri, 4 Dec 2026 18:36:07 +0100
X-Gmail-Original-Message-ID: <CAFZQkGwgHrTKC6R5q0L2n6QYosRfbT9M2_QxkQ+ZvY2DGrCQig@mail.gmail.com>
X-Gm-Features: Aa3M54o44dMARRI-dUrgmc9htvsEadJ6ggyFo18pDeqbHLNXKE5eqOhFzljwv2k
Message-ID: <CAFZQkGwgHrTKC6R5q0L2n6QYosRfbT9M2_QxkQ+ZvY2DGrCQig@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic: reject colorop property changes in async flips
To: Melissa Wen <mwen@igalia.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, contact@emersion.fr, 
 daniels@collabora.com, harry.wentland@amd.com, alex.hung@amd.com, 
 Robert Mader <robert.mader@collabora.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 kernel-dev@igalia.com, dri-devel@lists.freedesktop.org, 
 sebastian.wick@redhat.com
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

The change lgtm. Consider it Reviewed-by: Xaver Hugl <xaver.hugl@kde.org>

- Xaver
