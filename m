Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C68F606A320
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdV8LKPo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFE4B10EDFC;
	Fri, 25 Dec 2026 09:33:19 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CAE610E112
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 07:23:22 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f59f770a06so15339105ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 23:23:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798097002; cv=none;
 d=google.com; s=arc-20260327;
 b=Qna3bX26rx38JfaqMNybkSF5SC9QdgJ0TS5dlexLu2upP5ZX0srJFZBne4Iw3rZ1eD
 Jln4RP2FAVTFAXDyWSN0jAguM3QNcb1fo4J6qF6g+0wc/mjkqIL0Tmu0LuCMMMePAalf
 TYLV6KMR5qeKFeOytAh++X2l3NSCbKs6E/7LzudsetAd+oQjSZzc7bWa9G1x06gMJS6C
 E6vq9iCY5E6F+Ss3bzV6QfuLg6Vvz95++m+th8BbRgakjWWlr0oTkCoCyLAneJ6TLPg1
 RQFioGB+Ma5vblJeznN1BLeEhRP56GOiH7MmitbTAsEcNXBj2kDG7OM7zTJv3Z+xpY/d
 GIhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=AqBVMLzpVlG+6JxgCFsw8QGo5cqocpkvOmJDFprQiDE=;
 fh=WqBpYVud1vnQVuHUwoMDEe5e3EeR6mRsvOyVtT+ijMk=;
 b=i+ia25PWj+46STveTzbw3N90bd03V66R0gL8VhqLp4ZlEBIMN32X0JT+eKij8kVHyp
 M5bwGjHmoD3HRLuj8SYYSPlysc3UgTRuy6ZjC3p1x9nf9j8S4+WhKjrh6E01LnpvYE4Q
 PREwSWGEL6gVtI1PF71PH25NZfbYdCORFjYca3F07LKYZPpUiK4qUhrfXjhEKhrx4iiw
 43TivK40n0LbTrQLBQyDGXPtmPdpqeLXfeHiIABvVgES2UTUs846K7qiA0zjgYHtz+FS
 XOdq1bBpD0nPhMy4/bSXp98Vh4BksJhzdJg11br+uZZTizWiB5DGAmLDSzSqGN0v3Yep
 IWhA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798097002; x=1798701802; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AqBVMLzpVlG+6JxgCFsw8QGo5cqocpkvOmJDFprQiDE=;
 b=ZdV8LKPozQVySOaprdG6FzhkIjTBmCiWKfsO6eUkIBVWNpe/GXADHbghBm66TS4du6
 qGtzK8cmgLI+emqYC7L00q43jUvOb1K/6IYMt6GqC3kEX0yNB9kSQAYHjfHKZXptYgD0
 jsjCPUfSYPcHHgAasUkymWw1+gatvC6jyG66d3cNy9czPhhoIUCwU3yt0CpdoXiJ/Wsy
 livJ5JtsHXW19QO0ODlwWAu3rcIMfyZisPsOy2GxJ21LPGv68CmJ92VmpAdoMQX8P0Aq
 D9GBXjGJIwLdX7SaCm8Yv0wTxMnqFgH4qb5KAH327kfpL8AfR0o2SDcL+3WWb8AEyU27
 26jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798097002; x=1798701802;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AqBVMLzpVlG+6JxgCFsw8QGo5cqocpkvOmJDFprQiDE=;
 b=jBKhpR6ltEqUn8HUu/MCPAeRsgEy2AMTD8b7IF/TuX79IDyapDBd3Xc5jaXE3lVpiD
 FmQlMz5BZil821Xdf2BelokbBxF3Fmo5WirY3AFSloxeUJVRIG9n6KrglmZ5ofhfLNwt
 9U48SK8ZoCddf2mkn+fATWKUgesgb9iX0QfcQhb1k8I9YCk3h1VSyZTKmIiwwgJafjiD
 UKSQ5yq0B3ppfqB5OjTsQtRv7a1rWlyS41UYCq44q6Bs4KQM0ceOfZlBKsO2xdFeQUYy
 Z/lvha2+CrXJy1h6LYAPLDyWTz5SJ8FBC8iMEQU4hBMWpiRxc7PRRsnycaPCQryGOrjV
 7lwQ==
X-Gm-Message-State: AB4q+uGYWbAQwBLg9vJ1EJsZztMctsB4VsTnl5Ix/p1FwHzcK0Ejg+Zh
 rOdVFDoj/6WUTFPdtQcNql9oHkxWQAFt4FzOPBFCvdUJwJtMbK0cuTc4ct5q464YGdE6UJXZXea
 3GhvDo/EGHg2paSeW+THL9HQAOqAXgZjoG3Tnq21CLbAkpxw=
X-Gm-Gg: AZFdTZci28HBu5kWXHcYAUNsgzvJeoN29PKdp2VezEj1v4P5mnJffFeTD82LXrk1ved
 ibq5KKOwvUNtDP3JgNKGA2c5xpN7Ok8LjoPMw0NqcwoZCUYGpMlpE3JUqSjJvX/BZXoO6bh43x6
 bklTDP6xdpk9sNy+ijoHR85VXFJs01OSrFDYpRO0G6VArWZStLFlCFAPjtF76Ny9kYbrWpoY/Wk
 LiR74gbfLQ/7tqLWyEKioITpJejyC2PXs+/aT+J17EV8FdBDUeFKujdRxEfW7v2aZQ68XF6SlDr
 dqotcRExNaIrshG7as9ff0JxvobnhTDsjzqwbmhP2Rd3NPQ0SEA/CFP1ZEcQ4kexW6nFYmWqZ4H
 5yPIDv+n2QxTfNdl/zB11qcph6FBHjlnDbMm6WjRjdCRK1k2q5SE2H+VhpCRxt3iK6HRZM0RFH5
 pyhaTRHM8HbgfpNAbt
X-Received: by 2002:a17:903:98d:b0:2f7:38ca:2a32 with SMTP id
 d9443c01a7336-2f771d44345mr65117475ad.1.1798097001617; Wed, 23 Dec 2026
 23:23:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: kittener White <xkittener@gmail.com>
Date: Thu, 24 Dec 2026 15:23:10 +0800
X-Gm-Features: Aa3M54rcTbeN1KJyyROfSNeSC40okX7XUGnejIUXmptxHHjgNSlovTMSEkAMQgM
Message-ID: <CA+cu=H=cAuM+pwjbEz+hJiuvKvX2r-50O1Q3zqWFQXw-rekFRg@mail.gmail.com>
Subject: [BUG] drm/syncobj: sync-file import nests dma_fence_chain as
 contained fence
To: dri-devel@lists.freedesktop.org
Cc: linaro-mm-sig@lists.linaro.org, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: multipart/alternative; boundary="0000000000000d9ba406635c15f8"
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

--0000000000000d9ba406635c15f8
Content-Type: text/plain; charset="UTF-8"

Reporter: Kaiyu Xie

Affected versions:
- Reproduced on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.
- Source inspection of Linux v7.4 shows that
drm_syncobj_import_sync_file_fence() still passes the imported fence
directly to drm_syncobj_add_point(), and dma_fence_chain_init() still warns
when the contained fence is itself a chain.
- v7.4 has not yet been runtime-tested with the reproducer.

Summary:
Exporting a timeline syncobj point to a sync_file and importing that
sync_file into a nonzero timeline point can pass an unflattened
dma_fence_chain as the contained fence of a new chain node.

This violates the invariant documented in dma_fence_chain_init(): a
dma_fence_chain may be linked through prev, but must not be nested as the
contained fence. The caller is expected to flatten the fence instead.

Relevant path:
    DRM_IOCTL_SYNCOBJ_HANDLE_TO_FD
      -> export timeline point as sync_file

    DRM_IOCTL_SYNCOBJ_FD_TO_HANDLE
      -> drm_syncobj_import_sync_file_fence()
      -> drm_syncobj_add_point()
      -> dma_fence_chain_init()
      -> WARN_ON(dma_fence_is_chain(fence))

Observed trace on 7.0.14:
    WARNING: drivers/dma-buf/dma-fence-chain.c:274 at
dma_fence_chain_init+0x397/0x470
    drm_syncobj_fd_to_handle_ioctl+0x5da/0x820 [drm]
    drm_ioctl_kernel+0x210/0x420 [drm]
    drm_ioctl+0x694/0xd60 [drm]
    amdgpu_drm_ioctl+0xe1/0x1a0 [amdgpu]
    ...

Expected behavior:
The import path should flatten or otherwise normalize a chain fence before
installing it as the contained fence of another chain node.

Actual behavior:
The unflattened chain reaches dma_fence_chain_init() and triggers
WARN_ON(dma_fence_is_chain(fence)).

Impact:
The demonstrated impact is a kernel warning from a DRM ioctl sequence.
Configurations with panic_on_warn=1 can turn this into a denial of service.
No memory corruption or privilege escalation has been demonstrated.

Suggested fix direction:
Flatten the imported fence before drm_syncobj_add_point(), potentially
using the same dma_fence_unwrap_merge() approach already used by the
syncobj transfer path. A regression test should cover timeline export
followed by import into a nonzero timeline point.

Reproducer:
A small fixed-parameter C reproducer is available and can be shared with
maintainers on request. It is not included in this public posting.

--0000000000000d9ba406635c15f8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Reporter: Kaiyu Xie<br><br>Affected versions:<br>- Reprodu=
ced on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.<br>- So=
urce inspection of Linux v7.4 shows that drm_syncobj_import_sync_file_fence=
() still passes the imported fence directly to drm_syncobj_add_point(), and=
 dma_fence_chain_init() still warns when the contained fence is itself a ch=
ain.<br>- v7.4 has not yet been runtime-tested with the reproducer.<br><br>=
Summary:<br>Exporting a timeline syncobj point to a sync_file and importing=
 that sync_file into a nonzero timeline point can pass an unflattened dma_f=
ence_chain as the contained fence of a new chain node.<br><br>This violates=
 the invariant documented in dma_fence_chain_init(): a dma_fence_chain may =
be linked through prev, but must not be nested as the contained fence. The =
caller is expected to flatten the fence instead.<br><br>Relevant path:<br>=
=C2=A0 =C2=A0 DRM_IOCTL_SYNCOBJ_HANDLE_TO_FD<br>=C2=A0 =C2=A0 =C2=A0 -&gt; =
export timeline point as sync_file<br><br>=C2=A0 =C2=A0 DRM_IOCTL_SYNCOBJ_F=
D_TO_HANDLE<br>=C2=A0 =C2=A0 =C2=A0 -&gt; drm_syncobj_import_sync_file_fenc=
e()<br>=C2=A0 =C2=A0 =C2=A0 -&gt; drm_syncobj_add_point()<br>=C2=A0 =C2=A0 =
=C2=A0 -&gt; dma_fence_chain_init()<br>=C2=A0 =C2=A0 =C2=A0 -&gt; WARN_ON(d=
ma_fence_is_chain(fence))<br><br>Observed trace on 7.0.14:<br>=C2=A0 =C2=A0=
 WARNING: drivers/dma-buf/dma-fence-chain.c:274 at dma_fence_chain_init+0x3=
97/0x470<br>=C2=A0 =C2=A0 drm_syncobj_fd_to_handle_ioctl+0x5da/0x820 [drm]<=
br>=C2=A0 =C2=A0 drm_ioctl_kernel+0x210/0x420 [drm]<br>=C2=A0 =C2=A0 drm_io=
ctl+0x694/0xd60 [drm]<br>=C2=A0 =C2=A0 amdgpu_drm_ioctl+0xe1/0x1a0 [amdgpu]=
<br>=C2=A0 =C2=A0 ...<br><br>Expected behavior:<br>The import path should f=
latten or otherwise normalize a chain fence before installing it as the con=
tained fence of another chain node.<br><br>Actual behavior:<br>The unflatte=
ned chain reaches dma_fence_chain_init() and triggers WARN_ON(dma_fence_is_=
chain(fence)).<br><br>Impact:<br>The demonstrated impact is a kernel warnin=
g from a DRM ioctl sequence. Configurations with panic_on_warn=3D1 can turn=
 this into a denial of service. No memory corruption or privilege escalatio=
n has been demonstrated.<br><br>Suggested fix direction:<br>Flatten the imp=
orted fence before drm_syncobj_add_point(), potentially using the same dma_=
fence_unwrap_merge() approach already used by the syncobj transfer path. A =
regression test should cover timeline export followed by import into a nonz=
ero timeline point.<br><br>Reproducer:<br>A small fixed-parameter C reprodu=
cer is available and can be shared with maintainers on request. It is not i=
ncluded in this public posting.<br></div>

--0000000000000d9ba406635c15f8--
