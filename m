Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F5C606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEe54kGO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F29810E7D8;
	Wed, 30 Dec 2026 19:10:25 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A7A610E7D8
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:10:19 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so5196421f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 11:10:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798657818; cv=none;
 d=google.com; s=arc-20260327;
 b=JBc/0EENEvcOoF/C0b4QN2gH2wKGlcI8M8aTxkQzxNYQeMlfb5O7gu2e1H1HxvjUZG
 d+FCaSI1mfW/g1kokmEceUCyUmrC6auqEWiyokJUafO9CTugKetff2KdmAk8TmMnk1f9
 PnCpGReqjUD5xspcBjasJrr+pMO/neN5Tmno/v1ihs60QCj2x+lbm89njU3hEcAmGEIE
 l14Q+BNKfwsmuZ3aLtX6f1BbSeZMdZpZnWxdftVPTJqNqpXJNVALPzxUN6lo2p4BZyoR
 8RhUojXBUXHOE2dQxg9aLh2HtEjswXOQzw+GlYMtx/xItUsF7hkqpee2qnDv+/uM7kU8
 semw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
 fh=hJ0CFMwznpknEZ9UBWkgri/HRLcha9/gEZnr+8Wpl+k=;
 b=Td4CfaWGFdHVU8B5zMxD3o6Xt+3qxwhMYGSNAAL7LIOZjpqSJdGgIZRlUIAB078hQ+
 E2hcnOCI/nUGoFaHG1suQT6DbLX6Ba+NX9oy2a639v6YeaD3EOCj/KByneG1ya9usFnO
 n+v0VJ9EsNedo1tjPUYotQ6YXWjRjlrlbTkePObX+CZw74yV8VS6ji5oY2KtTkNeFboj
 Pmkb88Xd5QbAR6YeVl3dkzpvUD5Eax+kWyztuvEAxSdQP9ggYCppKXwLexJZyPP5o9gj
 IXrVAAAVoHahkepig6QjlWxbduxQEwtBBMiGPSteKx2VvCjTr4sFMW43acBrNEoizK2G
 njRg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798657818; x=1799262618; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
 b=xEe54kGOfBvDcX5GSYLNDtg7z3dAB2jjGKgwyfg+11G3o5VK5QPqhIfwVq0sIRqHXw
 aOZo3jtgRb3R53DXN8GWGcGsUOjECTLZT+xgTLCTIZirlpDNkIW/snZwRNdIdKlrlnzY
 LStSkmhHSDIXxi4HZZgkQkrJLWaPK+COgoVsvFN2guzND1hmphU9XhfQM/lJJNp/+l8D
 0Yd9497YrYuRjddD4C0qlJvJz7kvrGI7bn/6pfIKlgetmNEAoGf8HIGK+EPuQrSxZRhJ
 YOiPk1SVwU2W2p5mubTxI4raedbzcurSuP5QJFv6oDYcGuX3mpH6+zTc00nBzUD1WVno
 c35Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798657818; x=1799262618;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
 b=zSfApMZl+lMxDV3rwE4Afvb1283Znpr9fi1drsJaWAsXVNk+N+WfZQ0cJ+Dtkqtt6L
 ipK+UqtPeMawYu2BjpeIRdGmwpTnKAXwpBJNIV8vErBtxbBF53EAd6TQ92gta/qHe365
 INQqceB9Fq5q6J9tYSLBYtLOWCnYSbFl9pu+eNXmkP8FfqSZfZ36ogXrf/5oLYfz/OK9
 EYzmDsnH06Ano9LA22TVspBayTmqeMRJ0i4VKva2d0IwRtsvog+12rDpRW2xC8BeHlvK
 o5rFmzahmz/r71CpO/Mgz/0AfJ1EpsgAkrBF8sWU5WwHA7YWWJ0ZaL1I/Ds1qQmSIf38
 gnQg==
X-Forwarded-Encrypted: i=1;
 AL+hErHPKMTSInjZyCIhn8n4KE+LAcIydWv4ruz+VGjt/BAAFYRRXA+DEfWTrcCe5iHySjE3dmBZsoQogDg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHik4s+n15EkypQhHHt/8+A8xSv9EY7PXCdVdGLRqotbz7zo5/b
 hI24npdWzp+PwusS+R8eh6Lj4qYEkfSDkqIn88Uu83Mg0tuaWCLP1ZQKM9yeugAx1gtSEhMOeoJ
 0p0DwmlCXc+BqEvaqgg5/6/ew7oQDx7Y=
X-Gm-Gg: AZFdTZfZkXtzfVqs5Sliiw9vudWqnBMEjh8YDechhaxQ7wQrnCTpkfuZYH5gh2mMGo0
 yVcgxVcBptxjeDU17GFlBWv+k1cBSyFC5OqFNHLfZFHCB15TedYMQi4cVf0gLvzKHCSt2VPlZg7
 kRUJt2sRTuS0mWGGtSSFmIMiYjAtYfQuE6VO3juoJWwWBa7cOKUDpMyF3bgMBoZQW2xxq6ciUDz
 dvprFG6vJmXcFkBKQnSAnkHQtVf8ma5vj/IfPlM9QKv261XCROq6HbRJdF67xHgDn/T9jKpBeuU
 t0kfeS118QkvzMDFzkevDhbPHJaXdZOZz2UzLeBnPlbzVT0qGd2fMBfQGOPx7cgQHnL6QffO5sy
 wBerOoaDZBWX37mwg9ehS4PbBENOoQUACXRJF3ZTPyAjs3Hxa9h5ZU8TNVGRHtvmwKx40bSzwJc
 CkrmHm6x4yuLCy4EF8
X-Received: by 2002:a05:6000:2ac8:b0:4f1:5ee8:6339 with SMTP id
 ffacd0b85a97d-4f170d2c6demr7907894f8f.10.1798657817676; Wed, 30 Dec 2026
 11:10:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230175738.261074-1-gyula.sbk@gmail.com>
 <20261230175738.261074-3-gyula.sbk@gmail.com>
 <sashiko-outbox-293175@kernel.org>
In-Reply-To: <sashiko-outbox-293175@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 20:10:06 +0100
X-Gm-Features: Aa3M54rE_60h-pTcteUzmmgq1L85S7G01NvvF_163M4uuHIUWj8y5H_AwwwxQj8
Message-ID: <CADpv5=1a=m6H-J0OB8MVhK3huoT3wOTDKkp2tzNNqTwXoNv0nA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] drm/amdgpu: compare the userptr pages with the BO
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> - [Medium] drm/amdgpu: extra notifier_lock acquisition in amdgpu_cs_parser_bos()
> - [Medium] drm/amdgpu: O(num_pages) userptr scan moved inside drm_exec lock section

I don't think these are worth a v4, same for the one on 3/3. If I need
to send a v4 anyway, I'll get rid of the extra lock in 2/3.
