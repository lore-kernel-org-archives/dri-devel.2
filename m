Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A05B606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GEvuI/0C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 996B0112096;
	Tue, 15 Dec 2026 15:55:29 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C18C112092
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:55:17 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797350115; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:Yp4V4BQuWtnT9uk4NUZ4+OUrH+AR
 +bPx8uS/gJ2tHNffDFAJHSizINtp79WZQXeGAU6byySH0bHLTsGkwIuhW/eKt7WBiOhBysxfRwE
 kP2Gac+R/MVqD0Ioj+0QaYd5AFP5q1s4hIZngM2fCFZ6q4zk+7Bp/SPv+njwDUMNMRc8trxuwQn
 TDd7TgNCXqXXdQNwZndh3ucxxE3Y7XzacUuDA+4hxW0J7/+WmEV0qL1xiXxfrsEjYtkyQwzYcWp
 HJ9k2ytGRmL7jaaSFPa6bI6Hs++kcGAUbpvd3yt1PaI2wl8RhPxPag9b0bR40s3IfpFunJJtqA6
 VNOYDI1RSkzKsA==;
Message-Instance: m=1; h=sha256: pY6asSXt5yVa3k9+OaeAwT+oIm7P3zLUpgjgi4dGsgU=:
 6fLCd1njaKPOOvAuUwE2hFf940nE7s81ypLBkm/S0y8=, sha512:
 OrIPf4r6gW1u+cCRGcsTh848DqWRHroECzSsUXgJ4Jo+6n/0wfLgM0gtsyQFx1dCBX9tfhpg2WFYQnlg57QDYQ==:
 iVfJiXpzCxLpP/mQW9T05f2B8ZX9GP/ElJgu7vST6KH8Ldrdj7zUcUeYVkgfB7x/+G8o5myMb9QQpUnegzEisQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797350115; x=1797954915; i=deller@gmx.de;
 bh=H22uVYa4IH0DT4nWi/y3lYjd2YqPI4RvTSwIfW5UIUI=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=GEvuI/0CkGAD5GAoR1paZGf4NVrp+ytODcjl/imZQ2Bk82yezpKe6ou4DxSbpg2L
 zQvY12qZbcezhuXjub5gFELcG3Ycnas8eobrgvA43p4B5QF8aZc7ODtjfqPElqvu4
 Wd2z79qqs0cyd0gUa9duUoc2RoKx5hr9TK2D0pQZzbTR9MLrUxp3rg8BnDM5+g8W4
 vbY1U5Qc8FnsqLSPnjfSOwzxJ7pKCe1cvSsfWkxmGwTd0glsJQo3U3MIuAxJ2mqiU
 mbZn61UL/CdYdz0Ov2IYG9qqTuH08B7t7H36bsZG0HPRMLB8fd/gxzT2hE+Z7Kws5
 AooGm45hPnEM5ZhtCg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M1ps8-1xfhnP1nke-002Jbd; Tue, 15
 Dec 2026 16:55:15 +0100
Message-ID: <7972fd5c-ea77-4364-b6a0-4caad922fcfe@gmx.de>
Date: Tue, 15 Dec 2026 16:55:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: xen-fbfront: Fix off-by-one in xenfb_setcolreg()
To: weidongw@illinois.edu
Cc: Markus Armbruster <armbru@redhat.com>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <20261214-kbug-l2905-v1-1-5166383f0037@illinois.edu>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261214-kbug-l2905-v1-1-5166383f0037@illinois.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:/bwMLdL/1qTk763e1lu1GxsKxxlCkSiujVxU8KlrQ4MQH/GNwKc
 85zmU99jT7slXzjtOQRPge7CxeRxOSwkjOkk0Mq0mhC1awFCKzyoRzOM4Rk+A8jhuBZtLJg
 gBZnjmEdUQTLj0zKZbusNNoH5Chf2Zbn+8Z4wiFOkPdweoXVnn0h3vJUFUc2/j2bjN1YjQA
 OszMiXYuuo91wWV1+Fjtw==
UI-OutboundReport: notjunk:1;M01:P0:9Y0eknHK9QQ=;eDfGgt2N51LmUp2l42XU2hcenuH
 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
 HDfsvav8LBKFyQbvwxETWujdse8eIvGsE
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

On 12/15/26 00:35, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
>=20
> xenfb_setcolreg() rejects regno only when it is greater than
> info->cmap.len (256), so regno 256 is accepted and written to
> pseudo_palette[256], one entry past the 256-entry array at the end of
> the fb_info allocation. FBIOPUTCMAP with start 256 reaches this
> out-of-bounds write. Reject regno >=3D info->cmap.len.
>=20
> Found by a static analysis tool.
>=20
> Fixes: 4ee36dc08e5c ("xen pvfb: Para-virtual framebuffer, keyboard and p=
ointer driver")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>=20
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=3D1):
>    drivers/video/fbdev/xen-fbfront.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>   drivers/video/fbdev/xen-fbfront.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
applied.

Thanks!
Helge
