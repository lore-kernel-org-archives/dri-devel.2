Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F3C606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmSMTg/l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D424910EFC5;
	Fri, 25 Dec 2026 09:33:23 +0000 (UTC)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FE2010E621
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 07:21:18 +0000 (UTC)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso1062314a12.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 23:21:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798096878; cv=none;
 d=google.com; s=arc-20260327;
 b=Ks06l57qGUOg8crpx/GidNFjMWkKvjt1kQXxZ9MRox1WdWOdNx6sxuEQrY9ntg6xrG
 w4nCA91u+7ZCwQBcfcK9r+QlSfK5+lkHxJzPoJsDeAhZcITDv2B9lE6JmSN9Mk+6CcXn
 p+MsX1zNfIEDWNZC2M2m/dhtK92dpWeFgOdNjCETnWfk4AT6FtR96oFhn0YhFMIq6cHG
 ezVXBzXbTTm0Mc+BpsVAHRCantO5rEmmiMu7mDQ9DBJtk9j7iC8oEBrSUKoCVRtrkXi7
 CwkDlEQOClAd0V/U8Di7RcixH6x3B9J4TFOSBWk+PXh6TBQtHmEzTItZbJVFamDv2tyk
 9T2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=c8HZoqD1sUeS/WxA29llWtohs94lROOEwSoYJ2c0I/Q=;
 fh=vpKiHyaBv645mtKJD6iV39wRTIPODFJ86QBOgNP6BuY=;
 b=C81qidXKCHwJ+PyjZDrwHRHujnfaD3sb7NluTf81ZxtP0GF9mMCSiQvfp77Wa2iX/S
 Y8YqF/KUC4GJxt1mzJdgrB/Pg3SYV1LXnYLA0b9zPd/GneKkTnTscaqg3Xc2ljekaIoL
 g5nznvw2Dogsxk5X0g5ycpxVrbS/3/ntK8VzfDaqqJqXPRGaKXguGzWnIp1ya15jNOO4
 BX9w3i2j9G37D9c+ngQC9UeaSRbGOAvJG8MYFF5zlTCFVCsyAf0yzGzfpN3qx1GVSl0I
 LV50DAPkPOH3jTVVpKb8SaHvfAKXahvbrkz8RT+q8bBLvsSflD+zPFDevc1RckesIlna
 P3gg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798096878; x=1798701678; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c8HZoqD1sUeS/WxA29llWtohs94lROOEwSoYJ2c0I/Q=;
 b=HmSMTg/lneNC5RxCtEQWBEp6Hj+Z/hfS50x4GZDYycEEbo5upJzbO+bUUeznQVnOgE
 qO3DM5rxWHHmeRC/2IqrC5bktV2taC1knkDXSBerjDWigb3jyDMTYRILoOuewfn66k7m
 wR8S/eG/HObbTp3lWYtEjwM+KqYwun4JJP2Fs9H1g3yYiIA6UFwfLVD/qbAhyaeRxvTI
 sLalXfbKtZYmAYwi7JbmY2qEoTpYsGu41pqzmPs7O8JV19Zu8yQqFa+WBcDpEqNdgCYN
 Fwk45xbdtdB0RMlJvN2HmiomQvmybp2pnaRjFWIEmnSMV0SLTQ/S3M0uf1lq9fyHn049
 V4UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798096878; x=1798701678;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=c8HZoqD1sUeS/WxA29llWtohs94lROOEwSoYJ2c0I/Q=;
 b=icmrWWkJ0PpXOx3k/AX4+mcHExEo0P9YjCxL3rLB77oOQ99wVPfHAkuaVz/E5EK37J
 ucIahg1QCKlWIUY4iRUK6Fs4zIACf8WPxdky/6OKnrFVf7Ub5bnozz4OPxmq4kG5xWWa
 Du/mkhJtdJnQPphFb14Xpaf/l7x24y5WuMmGIce90oaEu9psGr8cSBTXfuPQ0nNDrtEV
 Qy0JgoqgQsOjMJO2tGLamJXYC8NVGS+vn2QAHQ0FizzNybbTUnVmvWGlanWcD+aMWE8X
 DxbHlp9vN7C7wUcW40h6/3Q1OKvrws364VQ0zJU60YbbjFZm3gTVtwfhtZsXjxxrbshX
 wFKQ==
X-Gm-Message-State: AB4q+uGHZHi3pTibl0wF94XydgHhsbALSAPpu6PC716C97sSyFNu/Nub
 oF/7hyNZyJkj2DmlpZ43EC5MFGT/vqQEag4YGgQzrw5AUiVl3XvZSpb3Fk8fkaO6KdCtkfVJsq9
 zbbTt1+bRrPmfE12M+7URwaQ/DRcu+uE=
X-Gm-Gg: AZFdTZfsFBK20vy6FppnMxbAJS+w1pq21DHc454MxlOEEBz/Z3hAQAeDQx9QQNFum3l
 mH5nst9VVY5sVTO1fIixhXyzZezLGHMwziSOs9YBNGjFeF77yfBP9cAucO4vpKVuphgzY6Gg3rO
 lQQ+oQ9cxB4w6vTwVHgHTDyM5RN/UhURRW1tun3rlntoDwUzhvEKSxY96hrA+n4oyKs8BTw4JCh
 wlsgloVQ2af+p6rhbOIE4f7wTYnAXzLX4RyfG6rQeW1e44qDVxEO/k1J2pDXLb395CPV8FxZ0hJ
 w+rxwdqUWkrCLuJ3RBOx4LM11pVLp2Pczf4ivwDK+dH/ewyanTlJQEB0/xGDOj+VQAXhyKf2R1S
 feVU2QX210lxVF354CbN8nS0Q/hqpYyDamVGqmvgTT2kg+ln2q/FX2uNGkMiaIbZ2iL1rTn9SnK
 CErz/S3EbEoBh8fop5
X-Received: by 2002:a17:90b:35c8:b0:3bb:ce1e:62cd with SMTP id
 98e67ed59e1d1-3bbce1e63e7mr5790784a91.67.1798096877913; Wed, 23 Dec 2026
 23:21:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: kittener White <xkittener@gmail.com>
Date: Thu, 24 Dec 2026 15:21:05 +0800
X-Gm-Features: Aa3M54qNUvTzKGkxqgIi5DdnRt50Ijpby06_wqi4zzh4Z36erseJV3aj0VrUeh8
Message-ID: <CA+cu=Hmqz7H0Dwau2KGOqrhTE+5JRVS7gj-mDf21Lq5dpxwRfg@mail.gmail.com>
Subject: [BUG] drm/amdgpu: oversized GEM_CREATE reaches >INT_MAX kvcalloc
 warning in ttm_sg_tt_init
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: multipart/alternative; boundary="000000000000ae08ad06635c0d05"
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ae08ad06635c0d05
Content-Type: text/plain; charset="UTF-8"

Reporter: Kaiyu Xie

Affected version:
- Reproduced on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.
- Hardware: AMD Radeon AI PRO R9700, gfx1201.
- The complete trigger has not yet been rerun on Linux v7.4.

Summary:
An oversized AMDGPU_GEM_CREATE bo_size reaches ttm_sg_tt_init(), which
attempts an allocation larger than INT_MAX and triggers the warning in
__kvmalloc_node_noprof(). The allocation subsequently fails and TTM reports
a page-table allocation failure.

Observed trace:
    WARNING: mm/slub.c:6765 at __kvmalloc_node_noprof+0x598/0x7f0
    ttm_sg_tt_init+0x27a/0x400 [ttm]
    amdgpu_ttm_tt_create+0x2bb/0x3a0 [amdgpu]
    ttm_tt_create+0x1b9/0x3c0 [ttm]
    ttm_bo_handle_move_mem+0x481/0x610 [ttm]
    ttm_bo_validate+0x263/0x4d0 [ttm]
    ttm_bo_init_reserved+0x407/0x520 [ttm]
    amdgpu_bo_create+0x89c/0x1330 [amdgpu]
    amdgpu_bo_create_user+0xe9/0x180 [amdgpu]
    amdgpu_gem_create_ioctl+0x542/0xc00 [amdgpu]
    ...
    [TTM] Failed allocating page table

Expected behavior:
An unreasonably large user-requested BO should be rejected cleanly, or fail
with an ordinary allocation error, without reaching the >INT_MAX kvmalloc
warning.

Actual behavior:
The request reaches the allocator warning before failing with ENOMEM.

Impact:
This report is limited to the observed oversized-allocation WARNING and
failed BO creation. No memory corruption, use-after-free, information
disclosure, or privilege escalation has been demonstrated.

Suggested fix direction:
Reject sizes that cannot be represented safely by the subsequent TTM
page-table allocation before entering ttm_sg_tt_init(), or otherwise ensure
that the allocation failure occurs without triggering the >INT_MAX warning.

Reproducer:
A small fixed-parameter C reproducer is available and can be shared with
maintainers on request. It is not included in this public posting.

--000000000000ae08ad06635c0d05
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Reporter: Kaiyu Xie<br><br>Affected version:<br>- Reproduc=
ed on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.<br>- Har=
dware: AMD Radeon AI PRO R9700, gfx1201.<br>- The complete trigger has not =
yet been rerun on Linux v7.4.<br><br>Summary:<br>An oversized AMDGPU_GEM_CR=
EATE bo_size reaches ttm_sg_tt_init(), which attempts an allocation larger =
than INT_MAX and triggers the warning in __kvmalloc_node_noprof(). The allo=
cation subsequently fails and TTM reports a page-table allocation failure.<=
br><br>Observed trace:<br>=C2=A0 =C2=A0 WARNING: mm/slub.c:6765 at __kvmall=
oc_node_noprof+0x598/0x7f0<br>=C2=A0 =C2=A0 ttm_sg_tt_init+0x27a/0x400 [ttm=
]<br>=C2=A0 =C2=A0 amdgpu_ttm_tt_create+0x2bb/0x3a0 [amdgpu]<br>=C2=A0 =C2=
=A0 ttm_tt_create+0x1b9/0x3c0 [ttm]<br>=C2=A0 =C2=A0 ttm_bo_handle_move_mem=
+0x481/0x610 [ttm]<br>=C2=A0 =C2=A0 ttm_bo_validate+0x263/0x4d0 [ttm]<br>=
=C2=A0 =C2=A0 ttm_bo_init_reserved+0x407/0x520 [ttm]<br>=C2=A0 =C2=A0 amdgp=
u_bo_create+0x89c/0x1330 [amdgpu]<br>=C2=A0 =C2=A0 amdgpu_bo_create_user+0x=
e9/0x180 [amdgpu]<br>=C2=A0 =C2=A0 amdgpu_gem_create_ioctl+0x542/0xc00 [amd=
gpu]<br>=C2=A0 =C2=A0 ...<br>=C2=A0 =C2=A0 [TTM] Failed allocating page tab=
le<br><br>Expected behavior:<br>An unreasonably large user-requested BO sho=
uld be rejected cleanly, or fail with an ordinary allocation error, without=
 reaching the &gt;INT_MAX kvmalloc warning.<br><br>Actual behavior:<br>The =
request reaches the allocator warning before failing with ENOMEM.<br><br>Im=
pact:<br>This report is limited to the observed oversized-allocation WARNIN=
G and failed BO creation. No memory corruption, use-after-free, information=
 disclosure, or privilege escalation has been demonstrated.<br><br>Suggeste=
d fix direction:<br>Reject sizes that cannot be represented safely by the s=
ubsequent TTM page-table allocation before entering ttm_sg_tt_init(), or ot=
herwise ensure that the allocation failure occurs without triggering the &g=
t;INT_MAX warning.<br><br>Reproducer:<br>A small fixed-parameter C reproduc=
er is available and can be shared with maintainers on request. It is not in=
cluded in this public posting.<br></div>

--000000000000ae08ad06635c0d05--
