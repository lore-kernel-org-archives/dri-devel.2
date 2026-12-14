Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B49606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=g4ZZ+sFJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4787010ECC7;
	Mon, 14 Dec 2026 22:39:11 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B86710F3E1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:39:04 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797287942; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:kcxaXNryMo6ih9BI8bJG7KPa31kW
 OFKEWQYIl1ZScSUedP71BBrCTnBW5SFlLnjsqGNrImULbxRZ3GlsKKVjLFtUrQVbZWGBwKKOQv5
 qcj/xDNChd9W6TqM9dQOzNlTBEjULqI4uT85e+eQJ9K8ysyzQGvE2CIhWTaJpBDmfhA4QIm3F02
 DaTUIlv8Y+G2/UjAjr3Z8w+An4/s5fdua0hWtKJOj4VpZywLX1mdD552PrJURORC9broTCveOWs
 G3uEMXRpcs9cw0FmG/D2Wbr7shyyi3EAPWRdObhUM3UlrWVn5jK6/fnuqEo+jP172z2/QeoejBo
 HmZc5/IYAmd+eQ==;
Message-Instance: m=1; h=sha256: EdL/ZPEzeXHyNimgRO43p674qAazFw89NYc9W6mFC28=:
 uAJ83cQvE09qh6aZ6pdWQFb1Pj7iM3m6c9gyaXaVFnA=, sha512:
 YAjC9epHmxTjzsETtoW8kVYycR2BH15GJjH6pOW2zJAdcg/BfMz9XGtMK4hWj9PkVq8kkcqqmFftZfkeFkkizw==:
 LineS91Gw0eBYQiIqCPu7z1I/nMYr36iBzUyWn+KOkxYHvMMJDQ7Xvx7YYqk0zv6VBhMtVGTW/q9zrlx7KzJ+Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797287931; x=1797892731; i=deller@gmx.de;
 bh=zTUnCe8/k8Kyzulq+cMX5PYaf1PXhKvdg9xLPsz1QFw=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=g4ZZ+sFJAp4y3JA6stDPsaw7uWf+SozqnCFYxYH5T9FmaNcTNi/Gnc/gdNzR/vLq
 26CGoWxgtYXEoQlV09URdSZT8m9X25yY/iFMuSoCQGLPFpJ5NJyb0TJScApHjVUO5
 jWFtoNZRbtwCY5R/hqtBKoelIeS5UJHR053YKQwqvldA82kUVZykqet9pf9JmcRth
 YmTqlLn2LncbfXSTyW5bkXS4Ah4/tnouizxKFKRS0bcUb42VcVvUJCJ63aaSoDa5/
 TDf5TZIltVf4xTQleD+eGaifTXDb9ItVorld9N3wMseD2eDDKJQZrPXlG+PYl215u
 1n1/vPyytFntAmTlsw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mqs4f-1y8QZ946iH-00mqPG; Mon, 14
 Dec 2026 23:38:51 +0100
Message-ID: <78989f90-9910-4470-a4b9-682dd077926b@gmx.de>
Date: Mon, 14 Dec 2026 23:38:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: ssd1307fb: Free video memory with free_pages()
To: weidongw@illinois.edu
Cc: Abdun Nihaal <nihaal@cse.iitm.ac.in>, Maxime Ripard <mripard@kernel.org>, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261214-kbug-l945-v1-1-28afbc3bc707@illinois.edu>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261214-kbug-l945-v1-1-28afbc3bc707@illinois.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:UsqxDcZQwEac4mC3euOgTiOZP4rX+27hQTQArO2IggDSx/tb9FM
 i5YDwVN29XEn+8/CwtuBzZDCSU5ZNnYufxVhkLHmAw2nCbmMiZ91VJ/bfTbZ1U4CXl1THk8
 FbQa4lSDoAWnsXoCNUhjaB4TGAx0vqTU6fGK2sD2zb/U5+eGormmeiuJgJJ2V5QhqDUxS2J
 0Ct7zyDJOGlxeRoX6gGig==
UI-OutboundReport: notjunk:1;M01:P0:zxDY++5AxVc=;rOa0hmSfCBXrpXfmxezS9p1Nzse
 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
 9lkhVhvu+8E/YnjFLIe5cZQX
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

On 12/14/26 09:01, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
>=20
> The video memory is allocated with __get_free_pages(), which returns a
> kernel virtual address, but the probe error path and ssd1307fb_remove()
> pass that address to __free_pages(), which expects a struct page. The
> page allocator then operates on framebuffer data as if it were a struct
> page, so the buffer is leaked or unrelated memory is corrupted.
>=20
> Use free_pages() with the virtual address instead.
>=20
> Found by a static analysis tool.
>=20
> Fixes: facd94bc458a ("fbdev: ssd1307fb: Allocate page aligned video memo=
ry.")
> Fixes: 164312662ae9 ("fbdev: ssd1307fb: fix potential page leak in ssd13=
07fb_probe()")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>=20
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=3D1):
>    drivers/video/fbdev/ssd1307fb.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>   drivers/video/fbdev/ssd1307fb.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
applied.
Thanks,
Helge
