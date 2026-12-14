Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1AA606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=qu1e6AEc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A15810F767;
	Mon, 14 Dec 2026 15:44:25 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61E7C10F767
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:44:19 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797263057; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:EbgqeOPhOnL3g/pNZ/2VUcVvP1vj
 TvigkN5lzxC/0t9WR0WL55SEEgcKP30S2e2UWShLeQtDi4OyOQOsP2HvxwWP3GtMQII1ft5GXtW
 ibowUp+6d+DHESyLggGzg4m9nv+vLyF4XrAI9ceYhMIT2cGWNIo0wYG6kvxlZSS95SN0E3Ay0MS
 yAi229voGvNap5OPIvBQKLBFuWZvXXqK785clztwfSsplgOBAVgQr0Q74krX0uxQ4CqUvB0HrPd
 clym2sGhZzX/HR84obBkdX8HSgGx2+LdVaBXZ1Kaz0WvlZHZnQgdsdSZc85P1u9gIMhppBRGA0j
 AwvculqlC7ejXg==;
Message-Instance: m=1; h=sha256: 4CahXFmlfvjuoSJwrHlIbTb6x8JDluSpa019n4lSw3U=:
 5O5WZx1LEXEjvQ5Ghl4pDCJFO+39CnxQJCDtkucC0e4=, sha512:
 43KSwDi99hEyTNvLfOzm3/26Ekd386BriA77tvkuq0X8FP695UcfCR4D/13dc61TLBlxtTUhpZ6Ba1yIUeiikQ==:
 kBpjx5ADM5XaJsvzKBHvwkjcqMoTVaoe0hdy7LvkIeygf5w0ds/snsKYGW4EZ8Q4gTR/wtjqS7jCJWSadH0cDw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797263051; x=1797867851; i=deller@gmx.de;
 bh=EU3WoEd7R8UVohvMTL1ajuk3EJMLaL973eOiPJqRteY=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=qu1e6AEcd9/PyLfxx+xG0uD2GJpjp6TQ5WIc47d3TlIN+t5OLZHlZs4iFQySrthJ
 Vh549CLkB19fB7G1Qruq2fB16+0QDhiVse3h1fkD7bvwp4XFwEyyqZuS8LiU9wbJG
 WpuXEzp7+5sw7JSLymgnFf2nxv60ZN7MhUpY2tgFQ6bhs2TmnvqtTF0EMJB6MzNL4
 uUe4NjdxzD1O1lXouJSpJidQI4RMPE3zIDI+t67HzLliD2VRQ4sP8hVpPqL2fMRPL
 +aO1OAyOdbg5Hk1EHMspLRIMzq8BK365m8SSfkF6Zemh2AqgElekeHZD1SSxHVadJ
 WuB5Rx8tVHjdl+ZwvA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MTRR0-1xpJxO2Yf6-00Tnj9; Mon, 14
 Dec 2026 16:44:11 +0100
Message-ID: <16ce1df5-2369-4939-b054-74fb5e381d88@gmx.de>
Date: Mon, 14 Dec 2026 16:44:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: s1d13xxxfb: clear freed regs_save and disp_save
 pointers on resume
To: Ziheng Wei <zihengw03@163.com>,
 Kristoffer Ericson <kristoffer.ericson@gmail.com>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261214132435.227801-1-zihengw03@163.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261214132435.227801-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:yyxtpmskcrncwxZcRE2EAxVLgNFI8g1s3WIDJn8Vtr9Qs9jj2EO
 fHE6ELbaAf4FNZfU9QrXZNQD8aDzpoc0TTPtDa3ysxc3SdnFMqQ5oCcY8kRFfDYDZQtozBq
 SgRB5kkTZONddlBfiqRlQzhXAvctprAMbRG+3itKZRn1CKR2z65pKgYxBDSuNFVduMs1jxW
 lS1hiCXOCv0yAGhfTnlwQ==
UI-OutboundReport: notjunk:1;M01:P0:eF5ODAAJO/M=;3LIUHQ8NWeZvx6IR42lmMwECXtp
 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
 v+E7EQJGkXXX/ApnN6QDZaBq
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

On 12/14/26 14:24, Ziheng Wei wrote:
> In s1d13xxxfb_resume(), s1dfb->regs_save and s1dfb->disp_save are freed
> with kfree(), leaving dangling pointers on struct s1d13xxxfb_par.
>=20
> On a second suspend/resume cycle, s1d13xxxfb_suspend() skips allocating
> s1dfb->regs_save because the pointer is still non-NULL, copies register
> state into freed memory with memcpy_fromio(), and s1d13xxxfb_resume()
> then double-frees s1dfb->regs_save. Clear both pointers to NULL right
> after kfree() (clearing disp_save as well for symmetry even though its
> allocation path is currently #if 0'd out).
>=20
> Compile-tested only on x86_64.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>   drivers/video/fbdev/s1d13xxxfb.c | 2 ++
>   1 file changed, 2 insertions(+)
applied.

Thanks!
Helge
