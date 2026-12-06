Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43966606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoemRYs/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02CB310FC15;
	Tue,  8 Dec 2026 15:44:09 +0000 (UTC)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com
 [74.125.224.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C492610EDB5
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 00:56:04 +0000 (UTC)
Received: by mail-yx1-f43.google.com with SMTP id
 956f58d0204a3-67db35e7953so1911455d50.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 16:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796518563; x=1797123363; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YTTsvDd6dy3fcLJBGYPEBTb1Ei1wH2muC1GZ8qJ9J/Q=;
 b=uoemRYs/gXrkAo61z6qg7WUPedlQ0vmviQyYuAI+UTcXBaDyFyDiX9przKXge2+UUq
 hu1Vphhm3b9z9xJ/ju2GXmW7gbDeshoMZdkZ3df57FT3jCrO5lBY6zRQdulX+S9yFX7/
 fcYfjK/HAIkTW3pDZ4k8RcNWAtfbAvjIuBBFbCDrMQkD46OdajrBY6fbQc8gGf270wmF
 3ISyY2RzlisGqs7kPn337cTHIbIg16RKR23RGGUPJHVR3RsiVhqL9pWurb4fPyCUxIkj
 ApSvModnCEg3LKg7HsI7eGJ+MjQYHraIi5cphs0RgUjMKE/HwTbhWSgMF25XcJHatbMA
 xdNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796518563; x=1797123363;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YTTsvDd6dy3fcLJBGYPEBTb1Ei1wH2muC1GZ8qJ9J/Q=;
 b=PMzcjz3Vs1pja7Q4y7ZH56AP9eIKm++iuz+tIovIw61ug2MN8ddeGqvD+aGnZy3O51
 ZbQZ7Ktdrv+8u161bJ+tNQhgf2n1NMGl9akjQRzGX+un695YMBqdMCtahwribXwkdhAp
 RqOw23tjBP3Pv622wHVTSAkT+hFNu/hOMhSxJLzhHHgFgbEWIYSFUe/ZQzp69JKET5F7
 P5QCn0gEWG60rtadHdaV8I1Q27yj+zSHEp4cr8F7vpgOQm0TqgCLLTvxHNakwrNmdXrA
 m8b9xmOiB5tsla908AT8ZXLOm+jYr3ou8viGmWA5Y/xra3pA0v6RZ5PBhlSfr4Da1lqZ
 TxMw==
X-Forwarded-Encrypted: i=1;
 AL+hErFarm/mrVGCDR+rYf3R1cVs1ZIdEXBCE97Pvx/FpojzkS5sDEDWXAs+4RKF54K5fmdRdB7SJpvLgIs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF+MFK+5iKPF4sMrrHOyE8dD98Y9MsgzSx6hmgjHl20WazUQZPQ
 TcI5eXOsT7QXdk7CWOugIm4PnYd6qXmWF778Un0tWqF9I24/EqlDkBPD
X-Gm-Gg: AZFdTZdlvan717yykvatOmxc4kDtiA+MzPyNv0rvpBri40HegoQ2ohF4L+OwUl26rx0
 w6t2TuTnstMop7cMAF62EhAU6T8OqF6KGf4D/wYcaScVGL+BFhu4PPZEaPz/baCcMCV5KoKZete
 haAR2p+570BofuHEL0KQFbM58OVEQ2Oll+Wm5t1YWbmc3VvZB4kpUsL+lCSSRaWu4eUsPdaOjsD
 9mjI1cPfgTXdZ1ThZt9hyBpUx0s/GM/qEQzSsfdXTua7r14VnoqHXkHunrtBUuhduBz+ktYGqOX
 SV0I8sMZqRymhIFLkz5N90E7l4J8i5JnhWA0vuBkOLwpbrsTMdJnO9ETpacn8ma1iZM2TJOFDDf
 ZNPLbize/KA0NQLStsuTlNPuK0b9pTJAD9D85QkdOZz/n8Vw1AJlsssvv2hdiC6FV/6tNWqRQNy
 GPJLfd1Grq+qgnkXk1xeHJ55zX5aVAWBhnRH20dc0bCBY92Xva2GIiwNKWon1md0X2AzB/mAkvg
 v0vTVnlq1/DKZiaBvI1pXIMtYVkg/iTYedh9zL3hw1OWKxTqFeSz+OV6X1ocm9oOkbhSOzBAM81
 0nFFJ91bXCEp6wwoaJMe9qqypKi9qx71HtHW4ghM9xlv5y4xqa16ivQR4ylr+mOG3wDL2d7+1YX
 P7g8K+O1jxfdO4c4P5/6ddY6oKrk=
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2d7 with SMTP id
 00721157ae682-8b66065bc13mr23983677b3.41.1796518563465; 
 Sat, 05 Dec 2026 16:56:03 -0800 (PST)
Received: from
 runnervm5g69j.bgrctk0vrlie1c5jzx0d40xmda.ftyx.internal.cloudapp.net
 ([134.138.61.244]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b660e183acsm27531007b3.45.2026.12.05.16.56.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 16:56:03 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: George Zhang <george.zhang@amd.com>,
 Harry Wentland <harry.wentland@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] drm/amd/display: Fix three kernel-doc warnings in dc.h
Date: Sun, 06 Dec 2026 00:56:02 +0000
Message-Id: <179651856295.2146.4120001127675774171@gmail.com>
In-Reply-To: <e9f6c298-fa74-4829-8554-a248e5fe77b1@amd.com>
References: <20261125193813.2444470-1-takano32@gmail.com>
 <e9f6c298-fa74-4829-8554-a248e5fe77b1@amd.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

Hi George,

Thanks for reviewing all of these!

Just a quick heads-up to avoid a conflict when applying: this patch
overlaps with the earlier 2-patch v2 series ("Document the union in
dc_probe_status" and "Document max_gamut_remap_coeff") that you also
reviewed. This single patch covers both of those members plus the
stray /** comment on line 3883, so please apply either this patch on
its own or the v2 series (skipping the overlapping hunks).

Thanks,
Mitsuhiro
