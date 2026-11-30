Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993BA606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLWW2oR7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DBCB10F19A;
	Mon, 30 Nov 2026 15:15:32 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17AD610E0E6
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:50:10 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f048476ab9so70047345ad.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 23:50:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025009; cv=none;
 d=google.com; s=arc-20260327;
 b=ezjPR/frdAikKi8kdjM3AJxsZ6y+lEiykCYt6agnf4dXooT6uGFhm5ngrSvbnnNAhd
 IwmjvYF/e+NLexxAfulj3u8FnkQ0/W9lo+jnrVw1Pz6PWG/3S7oykm6AqZiL6QIka9E8
 qD0/0YawKrs4Zw3gZ6ITnUjfEqlFjAtpfAV9h953DTfNdZD4v15/IuRiOZgiPYgg/GnY
 brmzR9krToaswirxkF9+uq9KdpKw4FSMj1xoiOjSlk6J480j7avu6Z7Du3yf+iBjXVMP
 /c6dfSg20Dg6aYPDcti0Jac27+GSOFmC5H2/vGpUMpC9b6HYQela/pWql1H0rLvEo9oj
 t84Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=y6/DEZSEZ6Ii88iT602urvw7SqhHY9TFEqiqn64sfJM=;
 fh=FqGGC161+K9UjcqUYQJrmcrbv1iWPea0Jtd2M8w/R/w=;
 b=qOlmBM3bOJ6mWXB0yr4HfWCDO/6aN4fzQs9E+DNQX3dFURpbZ3NHgKj++BiCXY1Csq
 vklHyGaxFXUSTC5kOGqdZkphpp0Cie+JosKz5spxnA2lhq+S7QRQ8PEmhEJROzJuvlhn
 Lzm33tN44O3fLivJZDg9Wkv6WnFrH1R0bQ/qXmByANZA5EdRTFa4dnxmWORN2psj3bqS
 L85VV1RLOdodLqV4acgsjKs+q1RkrcqScLgynOFy/z6woq1eKKe/+XUjaNhEzHsSyE+c
 /NmGT1aLuI+npx6ExYSCcGdeM48K4AxnpvVcRDKgEQc120LKUe+PbYnrWdZnMjVvGcE2
 3IQw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796025009; x=1796629809; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=y6/DEZSEZ6Ii88iT602urvw7SqhHY9TFEqiqn64sfJM=;
 b=vLWW2oR7MwRGwVhShT33VUugxVlVfO41qS4u0KEuHxXnQpTiIG5ce9pi4OeVqdeA/t
 i7KmaiJcAlN5/ZREQpjzyjtIpLtnDEX8Sbi4fFv2DFxg8rvQlJuM46eXI/xTBBNg7NgQ
 6/ZcELTwH5jl4+hVyBNJZX+/o+hnUgAjRvTylXrNutyDQX6y6xFamYNacxSLv4S9eQZw
 61Q0eDYdmIcznv87yjxE7GpehOVwAlWxxyoRbm4roXqrDN/q6D8m1IkaIrkyvrF11lDD
 ZpXEEosPUlVXe7sYVU3rimaf1v7bqTOCX1ru/m9wHCOxsSjb6AbKmvsFp7HVZpXMclFQ
 mKBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796025009; x=1796629809;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=y6/DEZSEZ6Ii88iT602urvw7SqhHY9TFEqiqn64sfJM=;
 b=qAbkPQt4ciHpbyvUm8PBvZxgwj9esGArLkolYubJD2TDIfs3rYWEYkciFNStsyKk/y
 fcsDIkXsJy7iHQ4JrCiHYQr8RpCnkqovn786sCJN/6F1UMB1tgLRN4dV7dyL1Dj2J+Y1
 WGb2Naf2RTZ1QxZ06PW4wuOIhiK4vO9AH7ix6sF46Fx2ZHToguf/2BMTH4VeaOFzOlUA
 Meo4w6qP34ixPBJoAHdA44ZqYL+kL/5n1VFLwHdSyGJkZbnd/+/snukt0SVCI/ZwHh6D
 6BvxAFBpxrtbvdTzzz/0B7SMwLcwIfIx7w7aShH0lvX2pyqqzhSUJD2mevQkL3LPSS1q
 6hgg==
X-Forwarded-Encrypted: i=1;
 AL+hErF2nYdz1UF8Vll2USXjqfBqDkzfkh142wbjw1b6TKs3AmSI6h79YgUZhkmqdr4D051+xCmMzMF0qB8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9/piAnQc2XAJ9b96DyqY+uOsKrU7E8tfal/oqSLzu4Bzh5PUGs
 lPw6TZ+iVLP04fzL7CD5Jp0Xl1Y1hD2N1cMOsnyz6tipkcf+jzE8g3zrtdFWyUWo82oNFOud8Fw
 O+qPUFf2neTQsgkBDqzsokRnWF+vFMTPKQmh4JP1MCsJF8a3YpNqlOzYU2vwwM5WvRpDuJ4xoqg
 ==
X-Gm-Gg: AZFdTZdIM7UC6bTI6HTwRFM4IihzU8/W/rYVKlqb1nNSLx+Syqz+uSG3XuvbUkkuK5O
 qBNNg2YJf15GBrfVn+/3hI/jOrgUnt/6UQh6NgSfChDuWWt95AwrFPtwyeyh09ID3HwyQ8FcD/Y
 E36qYRrWOeKzhBQsEdZoXGvdBp5fJWWow1tXUx1XSzf+oYk+SWK+s2y247Gv/m0QI54EBJXVqCR
 Hlg9DIvR4pHLG/PyPuQNnJuWIbUK9OnVxh+fyTCMv64hFXqsM0N8mTnMGrNhTu7fNgErU1F8ORO
 S66+OhvP6h73hG7dPm8s4x86jgPkc63ncYxRQmKPu1FomJvYDGv25uZn2r1ypCyBc0/+p7Ttoav
 WQZmOgohZfBgcDAv6vmQYlb+wJlCPUDFtuwo9GjopWW+JLcpeBcdtEWemOZSkp8Fa7/l3LnuV9O
 QuktkdpGkAEw259jLmI4Xd49K6+9GJpHSrtWZx9lfzve3ogFpSLWKSAlpXFtR7iw2XyC359PDrz
 re9oDkPrqkc
X-Received: by 2002:a17:90b:2651:b0:3b4:fa58:73d4 with SMTP id
 98e67ed59e1d1-3b4fa5874e6mr12168610a91.50.1796025009529; Sun, 29 Nov 2026
 23:50:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260707093004.987846-1-phucduc.bui@gmail.com>
 <avRbEGoPh3bqR93f@ninjato>
 <CAABR9nFt8LDyupBiri3PxDTERAQM0qs+cRcM41TRo1gQVAu+fg@mail.gmail.com>
In-Reply-To: <CAABR9nFt8LDyupBiri3PxDTERAQM0qs+cRcM41TRo1gQVAu+fg@mail.gmail.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 30 Nov 2026 14:49:58 +0700
X-Gm-Features: Aa3M54qJKRdOHCphAz_nR8PLuYzOe_6z1Pp-MUrjyNx4DdTIY-_OewqNG0IZOLc
Message-ID: <CAABR9nGjV0J8N2YMtuUA3Mop=iMXqn_062O1tFCyYia1127rSA@mail.gmail.com>
Subject: Re: [PATCH v4] drm: shmobile: Fix white screen after resume when LCDC
 is stopped
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, 
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000b367bb066179a866"
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b367bb066179a866
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=F0=9F=98=8A

phuc bui duc =C4=91=C3=A3 th=E1=BB=83 hi=E1=BB=87n c=E1=BA=A3m x=C3=BAc qua=
 Gmail
<https://www.google.com/gmail/about/?utm_source=3Dgmail-in-product&utm_medi=
um=3Det&utm_campaign=3Demojireactionemail#app>

--000000000000b367bb066179a866
Content-Type: text/vnd.google.email-reaction+json; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

{
  "emoji": "=F0=9F=98=8A",
  "version": 1
}
--000000000000b367bb066179a866
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><p style=3D"font-size:50px;margin-top:0;margin-bottom:0">=F0=9F=98=8A<=
/p><p style=3D"margin-top:10px;margin-bottom:0">phuc bui duc =C4=91=C3=A3 t=
h=E1=BB=83 hi=E1=BB=87n c=E1=BA=A3m x=C3=BAc qua <a href=3D"https://www.goo=
gle.com/gmail/about/?utm_source=3Dgmail-in-product&amp;utm_medium=3Det&amp;=
utm_campaign=3Demojireactionemail#app">Gmail</a></p></div>

--000000000000b367bb066179a866--
