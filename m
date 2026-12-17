Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C5C606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1UinrKc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68EB311348E;
	Thu, 17 Dec 2026 23:03:16 +0000 (UTC)
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com
 [209.85.161.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE1D410F0F9
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:03:03 +0000 (UTC)
Received: by mail-oo1-f51.google.com with SMTP id
 006d021491bc7-71bb58783b2so26413eaf.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548583; cv=none;
 d=google.com; s=arc-20260327;
 b=PP2aVHaQTS3zd1qPKFC3e89GV6F8AL0aymkEGPaIUD+CH4b7m3swGPhGSHZ6w7Nl1l
 XMLWB0lsnfE52zk55flh4gQE2aOExfNIPmt65hKVke4FnCJYSrecsgtnb0YAHq1M3j/q
 UVQU78zC9UKnzGbizHbBMNfTSLYFhSuP6m8G6yAx4gEP5RNyQQahkIceqkdMSwvybbrz
 6yp7xvdRlg2pSmqAHTbhl/yFIDVRnSZME6AZjQFXf7ctF4uABY1a7dZurO/nFIKau9vw
 2v9CT8ET7dXd/+J8ReYsE0YrqeCSAhNYnDe8dACEjajP14yrsTE6BYQBmFhgP1xHCiMn
 hwgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
 fh=ojAdmua5X53g3/hOZ7/D0ECVF/XZXSif9+jHxrgPy00=;
 b=aREqUaL5et9S3LSuC7kRjt5TgE3G7WnIEJAcM6BLPfZixtYAWg2fI8iSA4xoPzZAps
 mD8udmvgMdTuKl4uOnuyJ5LShm5BDYkxrWKa0BBOtDbNbXNewpwbdy6ereVfUJTGaUIm
 BeExHFO2qDmGK6tMIVrIfel0kHbxqThOd6hnP7QjPuZ+9eJO1UwalJ1+dmsZQ8vKDIMe
 ZW5YZkrk82seizvCuO5S2OLGn0MJcb3xBt2yrpRgSSgPqVDw8LP+sFl6tolM4RVhXhGT
 oHyXwuAX9oqfuagVr0c9RgV4N2wvT9vH1kx6OMLEH3DMg+fTSxKU/A2JNUYOKV4HPrC+
 5v+g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797548583; x=1798153383; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
 b=Z1UinrKcMwMlMHTrVt/4JtOS0egRvrkXe3NEkfPuDmeATFLxt3c1aTjexaqP2jt5RS
 E9kCd+xio3I8RS2oQ4IiqTsAcIv8JH6DDxrrwpEDFabCnByPOzQ0thakuRz7BP+HLm1A
 tVcKS68GQW5AI8HQAEmqiVJUlBPlhrmEfAJ9RUsJCDxRvFcC5BOqFVbo49LO/bk8aEEA
 15Y+O9AFjisLdIAXz46+wElRhUgxrKImn6HdCrn13YI/2CDlVY1FfJI5vVLzDtcAECFT
 oJHeJbl5nLctbvLodYxHt5JQvSEvVi9dK/WpOIarmtLS3yzca8vzTs9dUKJcYeLfU5mB
 xiWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548583; x=1798153383;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
 b=ySsTTJXVjvbtFi4NujiauqisaBINhVNtITabj3ndvXRbj0k+RpNutnLLR6b8DR8jAa
 DH33dHEfbJL71Mxhug0V6wpMDZSlwVZqRMTsrHoJ3/O+Te89QMgOLpbQcUFBwCQ8hpgJ
 NgiK19tG6QJaqogHOmpBVLGPJUa62gRmqOl+wK91bzz1kl0SS8U6XYHd6obp85HvEn77
 zWpHamNsTcjrA46qTqp6DROWyBWW4/4QXn85ysWdPHORJ1X/ESccQWY2GauDxIUphEP9
 ymA20FqmR3ZDMcOI7KVAMWDoc2BU/bb0cni9rvkEJxSM0NT6h8QFE9NBPnB8tgNvFZ/G
 6HJw==
X-Forwarded-Encrypted: i=1;
 AL+hErEG2PNHV/QsRNrB3VxC1nRJC8VOEL5CV+3bYH8N5ffhD9UHq4/JoS5Igllrwom2DPPpd3QHVF2/yMk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+JWimGQEtxxbQU48VsvahdS+43MPJhL5UEv/tcFSzWBlN6Dia
 hR1e63qLtEmjrtvlMWjPv3YTEME6Us6zps+I6QRmkYWVHxaevaRtDEFrrTevBVMdWthvOq5t+rk
 8iIvMZ5mv7065DcChA6prW5cnaVUlHuc=
X-Gm-Gg: AZFdTZcHaxAQEq2zMEG4JtLUzEEo7XJweJmR3q+6ch+bFPuBYCTynOQ/V9gLYzbDnvT
 48HXyQqFV88S+mE3sgkkExtgtgF9zTrH3yLMHElVTMtc+qIhTGHh91jbP8DUkibu/tpkPAN7j9L
 dySw5t36Uy8So4bKzhrwUK3TMprjUXUTmRJGNrBYla6mlEpQFhKXqBOR7hEZb4mFRqgpd7c+15W
 iwM6cUQ0/II+Xcl0884JV1YCyNBXSjbBzepx6bM8ULbrW9uOUASYW0syQnfzAC1ryVvt/ZktCGC
 NuuXXnGRVhCkfLC8UXfHltwr17X8oeRqN9SzuEPTfBw6rL8+knm5j2yHvR9rl4tW3usCFWEpLVQ
 BrgHj19e3JkEuKMbOBila5p3RujSWEJMK7JFFy9cq2s5O3xeMatrl15widcCmtZhajMjrNqLsZs
 zj8xcdgpMNsqHc3DYVBM2bKPt0ox0fZ6EnewP6/o3XuHTl+KTgdwbquwVDExPeY2yXlO9JP/g0B
 w2gTsLz
X-Received: by 2002:a05:6820:13b:b0:722:898e:44a9 with SMTP id
 006d021491bc7-725d4f94fcbmr2945090eaf.2.1797548582729; Thu, 17 Dec 2026
 15:03:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-gfx-frame-cntl-v2-1-5543883833dd@protonmail.com>
 <9LNAK-iwkjuZsdDqk3oTMs6KPG2G3Bx_-skoOrK4bUCk54m115VThZEqy25WHpyk9Y8c-4g4KiOLHpj1A_c1qJl4qsryJfbz2bBr-EYmjyw=@protonmail.com>
In-Reply-To: <9LNAK-iwkjuZsdDqk3oTMs6KPG2G3Bx_-skoOrK4bUCk54m115VThZEqy25WHpyk9Y8c-4g4KiOLHpj1A_c1qJl4qsryJfbz2bBr-EYmjyw=@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 18:02:51 -0500
X-Gm-Features: Aa3M54om6h-ieCLt7HXFTc2oi9onzEbmpc3DYzTNUFa7qhP7pe-QVuzwSYcM08w
Message-ID: <CADnq5_Oy4yGYwRwz2hK3Mw9Qebyzyi_RmbAa8cTPQvY8f=DGww@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame
 and IB sizes
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Huang Rui <ray.huang@amd.com>, Luben Tuikov <ltuikov89@gmail.com>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 amd-gfx@lists.freedesktop.org, 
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Sorry for the delay, I'm way behind on patch
review these days due to the increased volume.

Thanks,

Alex

On Thu, Dec 17, 2026 at 12:11=E2=80=AFAM Eren =C3=96zen <erenozen@protonmai=
l.com> wrote:
>
> Hi Alex, Christian,
>
> Gentle ping on this one. It still applies cleanly to
> amd-staging-drm-next (e7b61e848adb).
>
> Alex, v2 leaves gfx13 to your "drm/amdgpu/gfx13: remove frame cntl",
> which hasn't landed yet, so gfx13 still writes FRAME_CONTROL without
> counting it.
>
> Thanks,
> Eren
>
