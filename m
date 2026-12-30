Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18267606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRkxcYlc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 682B310E5BA;
	Wed, 30 Dec 2026 17:22:02 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D22810E047
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 17:21:51 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so4503687f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 09:21:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798651310; cv=none;
 d=google.com; s=arc-20260327;
 b=Zlfm4nOMbUqPQ54oU9m5eCKljOvgrAjBn0NTSfLW9hMlLWrnhizVQvYPm/MRU0q7pi
 OfDvHtiJHSx7hiyaioAhSpe1e9ol2de5xuXbKI+RR2GZucr/yeSNclFrLWba0Sih5P+z
 gwOi31j5gLps82WbAxnQ+a0cD4AzodhOBc0BFfXwwJK5vX/W/bjDpXjg8sCSn/IIDIp+
 d04EKmqBzBH72g40YWym2zJ5eDcIEeaASb2RDW5tEzvyUe2OhXTHjGKE7q5Xwmf8PzDH
 g02byA2KObQIr7/GAPHBxCuvYCmmqXxzjf0Up0rpO4ULgz6e04+cIHcdzHQlnmEMbnoA
 xSNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
 fh=4O6ev9dac2IwVpY3jjl6ujsCofkzkAq1OJ8bvoVPDx0=;
 b=PiErcaD4N76XfI/HRhuSPT/dnNcx3t+VmhnkGV2RSZ9bDDm2CWyNiGEBnlOvpRcMSx
 Fj9bC1UvGkE3ewsbR8f/JNvDGebisVAxi+paCPtyNvadeSFLDGDgUq0pktZhe2fP1vgi
 BVLy+LWTUeGvW1CYxHODX7GdGf5DikZ7q262hAEB2BGoiIKeY1G38aY8jwgfy2XXq9Ez
 Kwo+G++Yvw7q+uHNr029nZXXX4Nj4wj4B4kroyuHLlQqcNk1Dp66IN179IVmW/RKheLO
 OocpvunSnoa+BwaJrOgj5USNqj3+LkeBWjEE+dmJjFeOMMEzfL0PiFcOWI2tWSlINYEH
 Ew/A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798651310; x=1799256110; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
 b=MRkxcYlcWnafnHHB5aTwUBvmTt9w5iMXLES8ROgsOQprG0VDnwWkrso4E7xWyPzBhM
 B5iR7z/BbMOuS9d1KOjuz4OAg/Khe5lb23H7v+Vd+pxTSnV5apIXFaThImu4PVhIiDW7
 VFFQzSKg1/XjXu5rTp9cYCiqSNE+9wKZOWS1nFeZc4KJ7m81VGbZltSgDZ5B4ZqNVnh4
 8hP/aevugDFKkptSY2AQRYEQfQx/xSbfkkOxlvoSPeiqieW0tKYtxRsxTdzCPhEAWl3A
 waEq9KFOmXDhFvcTiCu9+87AUQovpwWN0SnzDqIbixA8wIQax6UAitLIMoZlHIHibHF9
 0kvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798651310; x=1799256110;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
 b=LfLsTzEMQ2v+V00y6clj2xZpDVCh3cHxOtz2MPGq6IvADKCbBIdcaKvomFrP00LAjo
 P0Oh4yiUPNdIeNc+nErhMXBlLG7qnryxlZn4/HUv8sYimeBN2mJAWmbz1FniFVrPeVQj
 Ep0gQ/feqhZuCF8myWh2zSgYEvG4s40+jSYGoYa8NbClUcOEgG3VCPWQ5F6vgPIM0WRP
 ZBv52QoAopKFGK1dYU1nB53ZTvOx094sRgOBw3iTybI/QSbP+XyKLmp7plP1ILvE2cPT
 aBmLq4wJOVofyvXNYd7SW+q7ZnCJIivyzFq0sI68BOx0mQgQs343elB+sFt2wxvt/eCY
 cz7A==
X-Forwarded-Encrypted: i=1;
 AL+hErFC720ULGCmHIUxe2Kqhje29Y0WDUbLbQAgRp9QlGnSLEtqSo/zS/pRaQlWP63NpZ18zurBBMyt4ZE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1lnTilGLWWnk/Ih6B6QtJXFERiGo5AJU3WqQVpWDBZy/OnFkd
 cxE0u3kn1Q2vGzywtqiU0+M25RBZpwLw1IU14KGy6ZTcvc07Im8CTw5pbvvdKr/QcYSr/ajLHF2
 FwlOk2CvoX/Sei6aFV2zHbNp/roCg7/XauHlti7w=
X-Gm-Gg: AZFdTZfe3ufWJeccqOkVVzxGhc7qwO/8PeIfuY2AgCEkd0TVAazy6Xhr4SWefTPYAkK
 8Vp8TSWTuUGh08mSYxzhZc3SCSLPLKIQ0sWodugEClKIirLb7thQ8cS6Nlpt67hlLr4CRo+MO25
 J0B4IiDFB0RugJlyXarVC4KnjwNlIFe4apOrp7pY+cicRlmnfBkONzjN1CSlo5a0/1BJozq2Bpz
 NOaCyWx4X+ipnKlP+03h+SKLaZ15IfOUSnOVJi+36d+fmYNhuPVzaUvZSughD35eUY1OQ6FUldL
 qSATegkDXBwmIPD1botEuPn6AJQDhmgtPFBxjxLniSXfwDJ3VI0o31mgQwWZSiuPkwyxf27zgt2
 IKvkg9DK6bhzJYnEeJX5MylV1ooNeNQrBNAPLBUXggbhVy0yxTEEfyLasFJDD/STakq+xgiGHgC
 JvT+J6BRyx4/roXhhc
X-Received: by 2002:a5d:5f46:0:b0:4ef:fa1b:df1c with SMTP id
 ffacd0b85a97d-4effe8b9780mr45427975f8f.5.1798651309680; Wed, 30 Dec 2026
 09:21:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230152754.8294-1-gyula.sbk@gmail.com>
 <20261230152754.8294-3-gyula.sbk@gmail.com>
 <sashiko-outbox-292991@kernel.org>
In-Reply-To: <sashiko-outbox-292991@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 18:21:38 +0100
X-Gm-Features: Aa3M54r8IlstPHwjnnK6aySpxgaOtcKaEQZmX-zCQ1WDgGYBCs6Q0eWX4v565qg
Message-ID: <CADpv5=1-YDmqqL6OLnMurbszsSNJHpZMvuHFJPg2PymcZ+JBHw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/amdgpu: compare the userptr pages with the BO
 locked
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> - [Critical] drm/amdgpu: unvalidated HMM range overwrites valid userptr
>   pages
> - [Low] drm/amdgpu: Fixes tag cites wrong introducing commit

Both are right, I missed that the pages can change again while we wait for
the BO lock. I'll check for that in v3 and correct the Fixes tag too.
