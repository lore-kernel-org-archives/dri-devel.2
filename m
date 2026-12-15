Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49B4606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwQPgb2n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20D901122DC;
	Tue, 15 Dec 2026 21:22:08 +0000 (UTC)
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com
 [209.85.208.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C0961122F0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:22:02 +0000 (UTC)
Received: by mail-lj1-f175.google.com with SMTP id
 38308e7fff4ca-3b4f6cc712fso12304041fa.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369720; cv=none;
 d=google.com; s=arc-20260327;
 b=lOLANo1R3nffMXztwTYyD+qSJyid6o0Fo9ahXZelBTCtgqE8hUWo/Mi3Z+NYUbkyIn
 SoMdgyRpDjvCIaE54pp6uElXqlV32cgzsRwCAQoZXlvMc2FO4+2O0geX0+Bh2NPKsa+x
 sB7Q+NVve32PMQnOe2xpJwBgZFqnHfDILp+tIjk1Z3q+PCeTi4th2B8tcxZhmIJxjxtj
 JApOLdasN/G9Eg/EfXbzUqHth38rAMWarjqyFSrcyycg3kn2nUfb0TSTN1OdBJ9A5vcM
 gi8caxRTz7A77GIux2OYunUMa2Metbc5C4RWFZXK3zCD4jZzztSnxvdECQXY2BgSz+Zu
 6bxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
 fh=OeLjs44j60fZg7OSq2WGoi2AEGGz7kdMWYvSXklTAGw=;
 b=EDYphzaFVD1R7VYS6WGTq5x5EYkfjoeAd33nQqx8FzSCGGqel2xAoAQqjWrSVD23Sb
 Pn3VNzbzCl2K031WFFqP6VfbFtIMIqzCewjQpwkqeXXQBwTtRvRMMmGttSpeU6a5PAJb
 bvMbT1Guyg9EZFwqOcxEUYDYY6SXKsLxi9/V0G8AjoM5wnunmTMg0LZ5a97S8+VA3jpA
 Xheny+oXGEGPqapIyoUtNLa2SHmtVrxALe81Rr2LrLBkNOR8cgOUODl48ZrpsktDuSuN
 DYtUG55GphTH3Pj62GhsLI2rVw6paGHGzsiMcMpz1gBRA9Yb1duVQZOW+faNxsu6H1Xw
 Mzmw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797369720; x=1797974520; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
 b=CwQPgb2neyJ8Hjvbu47Z15DFSQ4GlB43NqXsNGIlKeTJ9oBSnLt/FLLxnXqRKw0aFh
 Int1eDrjPMVGZ+i0BBZ/2XGC7KjqxCygLnaJ4DOhjyU2U8z0zCcvoSYKzJOBUhJU3y2I
 JU+RlJ/2DOgfBj3KcYIy4ZyvSzan18MH2sXKEzIV8JO1J9ziHdFle7YZS+BgG23JmGDB
 uXbfop8mkwX+/CiNZ0+qrOL+UrvRSL/jQwGXgVUktTO4B1cgk8DNqzEKVf5+SGzXKwlJ
 y0Z3RWSWY8mP2B60w7EL2xZNbkFumx1f60T5m5bz/P2sV566KJz34muityYyyI4/wnaU
 phGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797369720; x=1797974520;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
 b=Vwaidjzp9ta8YYD73zHHsBb21eBf0H8ZjOPtju1lgF6alzQjiXLpc2bHRkoXxGqYGT
 BBOyBpnHq2tiiUoAt2rd16r6dq5H1r3Ux+AXKIbb8t1JFxhFNR3LX3hLJ3VKQE6SI8DK
 5dxq78O0l4GrIYKPs9OXYzqY2+LDdHZ8qmRLnyLb5CGCU+eweSnQqcZC+QOiriwVnNfT
 1WJPODcV0zbCngEDs2HrZksgPtn7fOHjTiI2GKX1a14wZ+dvGUUj/SAkjuB+WVUGPENS
 tgNR7WzOdHb3MhDthUAcFsCUqVd03rOHDXGOufDSg7pe5jNhQRYQlRULhWRFTsprnEQc
 vkSA==
X-Forwarded-Encrypted: i=1;
 AL+hErFs8phVPQBWgy9quhJelJw5x9oe0yLdYqA5tJJyoP/jh/d36gJznOjiBaOqukdt0LW0qgqnFL0OCYk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEvJrRC7ADeu4Bg5+4j6YlvmwWsPYWqEKPEKDWeBuGBxicVfMF6
 3YfQDwqHsz1xQ/rkRZoYKi5dpzdHugxlJfVZhu3YuY8d6HavcdNrik1tbUioYSVp3pDVgWgPrpm
 LypOpAay5ID8cOWfmWgYPy8ty36AGq0M=
X-Gm-Gg: AZFdTZcM9mWdFVv95GFcB45CHYqEqxj+JwcCTbhgVr6QEWxoKVq/4cb8UxTJL5rsb1L
 5nKa9/VUR9rCoayK36MjA/JXYNC1Wx7vBuAXlxIwg6uJj3C7jxUzfCm8ofLFTPIi2WoOEd2TnNS
 RXsWve3AN8uoLWDWUEpXaTWIsZ0nyrRDIIHeobGvq5d1vg0Mz00JwPsIS+IbNmivEbxp1EMnXqN
 s0BvV1x+llFI3fQjOVZh+1zZZUe4C84WRMuNhPD0mIoO1L0wvsfifH9eI8u7EmjtvTuR7TIq/Xe
 eXyTbk7PT+s81rZgEWlPyiNrwvn6gfiJ2qvSLCSV8v/7MLf7bDoVESFcHX3ZUWzbiAgDEi+GiDs
 fdbvK8x+amQZVxVH8rVL7SXTheQTsDBwvjLfj/oxqQgzKT0ekz8YhHkstCf/NoWSY8Xe51nPTay
 DQshVozTtqq7Xz/3zf6nAQhqUEilSExW1I42z24iKs6bKA0IlEry04+xTr4sIOD7g1vW53/1pHw
 yBCuUTcEKoEAwf3POsJ3CXyYDoVzhxumYxUSls8LL1qhTtLKEc3EGev
X-Received: by 2002:a05:651c:b10:b0:3b0:2e25:9f48 with SMTP id
 38308e7fff4ca-3ba07cd2f92mr14111fa.19.1797369720057; Tue, 15 Dec 2026
 13:22:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-nouveau-pmac-sleep-v1-0-360c08654a25@gmail.com>
 <ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc>
In-Reply-To: <ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc>
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 16:21:46 -0500
X-Gm-Features: Aa3M54qxGQ7FLCxUpuZ08Regg-Zhei9Na1PnBCSZNKb-AUaxQPhAnxOVMs5bzfo
Message-ID: <CAEdQ38GAQiw8wCyB40rJ6eFxp6=2ZqEg1d7J1urq3KBBWBw_Eg@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/nouveau/dispnv04: Support PMU sleep on the iMac G4
To: Lyude Paul <lyude.paul@maintainer.cc>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ben Skeggs <bskeggs@nvidia.com>, 
 linuxppc-dev@lists.ozlabs.org, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 4:19=E2=80=AFPM Lyude Paul <lyude.paul@maintainer.c=
c> wrote:
>
> For the whole series:
>
> Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
>
> I can't test this locally, so I'll trust you on this one :). I need to
> figure out how we're going to get this into drm-misc-next though if
> it's got a dep on powerpc

Thanks!

It's safe to take through drm-misc-next even without the PPC fix. It's
just that suspend/resume will crash on PPC without that fix, so the
nouveau patches aren't useful in that case :)
