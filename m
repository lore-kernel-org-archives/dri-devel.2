Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CFD606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=DbAmj0gL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35C8910F179;
	Fri, 18 Dec 2026 12:29:50 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C984B10F139
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:29:43 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797596982; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:kCe+CvSDugbqPsIf1zgblrca9btl
 fDU+t62ZEA7/qkLblQB0KeG+3kflHwPPOtpsjzuE+3hDqJ2oZFgrzHmmkmz3kXoQPpirabn5v6e
 7aTI2inKz7N5umLjhzgdcaCZfvh4KDYECHf7YovDa3Wxm54aTVMywbY5K+4G4R+0anbRP8gb2Iv
 pElQr0dZkl1O/R7TXE1sctpOjH0VmFHCauu8FiuSnq2GIlb3qsH2L/NCH8+ZHlGJ4/uVMRmLuZx
 s2rUMu/NNLrZaaGjY/kAxyd5/GANViuoSIQV5jVMUbc7Fy0a43lWauMcHgWQdmxR8mLYq8BXMkQ
 CZDNJ2wsAQbwSQ==;
Message-Instance: m=1; h=sha256: HP4jODHnpKnJG48lVfio9AfEi5ANYTSuCgzpCF8QKr8=:
 OIwGOQreDoSj4FMd1M4rU7uXoiCtsL46RQPYtLB8tmI=, sha512:
 LQXf7CHLffakXySYsVrI0uKufo05omGs9A378xOkjNwNqDHcyCtS+UfsZ9wXtP7eqwXL0qPTKYr/B7ZG81UMHw==:
 vCi5Yw/vigiLfc8UCO2tT1Gl8EypDWOreIrS8o7ZiwmB6I/kz5hZI+nUsOaLKQ5fkzOIITcCSfQHn2QUaTPypQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797596977; x=1798201777; i=deller@gmx.de;
 bh=UlaVNDo7kFx7BOqkMEr9HZ8/gdaYW5UVNUXsPAtIgeQ=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=DbAmj0gLF9IKuc7wTZ2Kfwm9gxZK3yAHa8vpvRY+8G3Ig47sjjduteefE4brGiow
 OFZdwAGBlskWCU77WK0hLTNgdGjnvArqzlddVhhy2NziHe/dFj886OGHmPz86dKuU
 oLdkrAKqHdCk6c+9SC1c9bBsPEvClmbznaS2DaHYOx7q8+vWG1UJtbR1hZm2Sh2tI
 vzfa5i5eldLxMN+5uQKWDjENpQ1AMynQEKWUKf0+ftpgkgHF6GL8ZIU15WvGDT4CY
 LK/ebQung4Tw99ufd1qb+GbzmiFbRd9XhSbXbOmT0cAN3Y8YNKnoH8/zKG5/B+A9I
 Bvo80NwRrhEdTmnMBw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MMGRK-1xve0E2vpO-00Kblz; Fri, 18
 Dec 2026 13:29:37 +0100
Message-ID: <a80d07e2-b561-42f9-b9b7-372c93cf58d2@gmx.de>
Date: Fri, 18 Dec 2026 13:29:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: pvr2fb: release PCI resources on probe failure and
 removal
To: Minwoo Choi <binast.c@proton.me>
Cc: "linux-fbdev@vger.kernel.org" <linux-fbdev@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
References: <DByl854G0bOfR4z1nqU_BbLmzao-rxkNDQL7suyKhbQVLIbtzxzb-KBxzZfE69kVTRkt7W2N8AgtHWoGU8KmyC4jhtYoj8JjwbhysbDdvTY=@proton.me>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <DByl854G0bOfR4z1nqU_BbLmzao-rxkNDQL7suyKhbQVLIbtzxzb-KBxzZfE69kVTRkt7W2N8AgtHWoGU8KmyC4jhtYoj8JjwbhysbDdvTY=@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:OTS0ZXuO3q5aqc3hVbgvyis7tfkHS20uMdKvQcg1ITquvRq1i4n
 MsDKZ0ZoRUmCMsoKTms2fuXU/SUiPIm+ypjMZlVfvl/3TJVMhvdwmOHyjFqufYBJZpe5Tqd
 6mP0s1OK+m/T45MyvLtT+tbde4i6RGP17ZRqTYvTfhEbGGYRbtX55HHiAdRx5lQDkZ5aQeL
 3bqFfNDymvmPaxPplY9XQ==
UI-OutboundReport: notjunk:1;M01:P0:oc/xppweMi4=;tVThh4LzMGWqq59zUh//iX412hO
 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
 EoA=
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 14:52, Minwoo Choi wrote:
> pvr2fb enables the PCI device before requesting regions and initializing
> the framebuffer. A failed region request leaves the device enabled, whil=
e
> a failed framebuffer initialization leaves both the regions and device
> enabled. The remove callback also leaves the device enabled.
>=20
> Balance these resource acquisitions on each exit path.
>=20
> An x86_64 QEMU KUnit test injected region-request and framebuffer-init
> failures. The original probe skipped the expected PCI cleanup; both
> failure paths are balanced with this change. Hardware removal was not
> tested.
>=20
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>=20
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>   drivers/video/fbdev/pvr2fb.c | 10 +++++++++-
>   1 file changed, 9 insertions(+), 1 deletion(-)
applied.
Thanks!
Helge
