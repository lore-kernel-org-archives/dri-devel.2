Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFA2606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.im header.i=@fastmail.im header.a=rsa-sha256 header.s=fm3 header.b=xLqV3nau;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Yv1kq/7i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54ACA10FFFC;
	Wed,  2 Dec 2026 09:31:03 +0000 (UTC)
X-Greylist: delayed 539 seconds by postgrey-1.36 at gabe;
 Tue, 01 Dec 2026 23:46:13 UTC
Received: from fout-b8-smtp.messagingengine.com
 (fout-b8-smtp.messagingengine.com [202.12.124.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 728E910E20C
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 23:46:13 +0000 (UTC)
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
 by mailfout.stl.internal (Postfix) with ESMTP id B7CF41D00598
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 18:37:13 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
 by ams-compute-01.internal (MEProxy); Tue, 01 Dec 2026 18:37:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.im; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1796168229;
 x=1796254629; bh=lXXOarBVrpPbe/fO55Kbk9o2ulATJKJ7kYoSN5KqPyo=; b=
 xLqV3nau7aHv2bE92MK5aOB96CUcW0zSLyvhdjKJMH1NUr/r9zJu9bfsyBI9tAPc
 C0lr4eiuNpv2a4RtKAsTXwtzpGLYO5cWYzVU9b06JEnH0F6vHoT7xMTJEykPM+bn
 XlNQFmzKG34v9pvJwXcNhApTHEWEzlDrIcqoEFEJNLji91cOTcdsKVMHDEfU3sDE
 TzUgamkMLB6D3vK6XBP8ESPNOAPsjADG6bYS38F6qnBF+nodjxXGXCPgdIM4sRt8
 x5P0T5adXPTS2vlTyfKmab8urIVH569K04kb1hzgneJeL9SsI1YMGYTr7WIzCDNN
 WlNf1UTAX3o8h3uE8iFb5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796168229; x=
 1796254629; bh=lXXOarBVrpPbe/fO55Kbk9o2ulATJKJ7kYoSN5KqPyo=; b=Y
 v1kq/7izp1ErVoShzIhfkbY+OeMVirlvqnoe0amPBul55Gjf4tG2YuVa9PMIxf2E
 uSho8QazuKfaTuorHs59+SrjyWc4EgslZSN9w6S4Pyf5YTYrhbpGP7qEH3VJYMfB
 nZ80L5RF5r+ipwVIAyp3pxQTRFIySxCcDzbcpN6LZ7icA/khedqCBfA7h38aNe+J
 EPFPpFk81wcb1ZXQXdFN9pbxyqacxU8/DggVGiMy1PuoNOOIevshR1gpBkX8cXNP
 egCi7w3cMMwtRvRRhz1oP6fUqYcEf4/BhG2TPkZnBMYfAdZtdvfgIb2uyQsGdC87
 Knwc9mxX+AgNCLoOSxRHw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=fastmail.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796168229; d=fastmail.im;
 mf=PGFsaWNlLmtlcm5lbEBmYXN0bWFpbC5pbT4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:XGGLa0A3b2huzoZqLpBmRtzK+P4kmAVbPpGHxydCU80yvVS
 7UcfS4ss8rpGUoc/jf9hp6FYAbAEMVt/xdNhSspneEHarxbk8kiutXrLFJTH4pDx
 k2zTCPUhIS78UeKuW0sJQ+mX/92ErpSn/e7ub5w381CUOiwImce6uSf9YXA+zRNl
 eWCCjDwWSKBRhhbeTXo3r8kq/bQdaE/mMInxoFBQPdjwORVldDa9nrObjf0iwBBL
 eeX+1UjLO2bdCJWsJu5YHWXJjlNdCO3w9UMWg3qZzoFKWnsZkebEgstSdWYokaNV
 pAdim7TeamzbElHtSVRCvDHHdqwMBMbOp8Jh/Ng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:cDU1sbTOm08buOaaLwQc9yljf2HZpGi2bLbNtSpA6Wg=:FSVWtS3koQ92d8z+r9/SZZz5GgVwxDWbSzfV1v3ks3c=;
X-ME-Sender: <xms:IFoPa3da6KLe-51Kpzi9yJ0cBJWozXV6PHA8cXqomJ8HA9oj7JSuxw>
 <xme:IFoPa4BCeJH8hKJoNF8QTDz0NM-cqCMYg1V2QOxVDh8NVNxyadJAxLKIgJN6TCn6N
 PAZu_l5P5JOvzj31E8Vi3R9-KG-UhOHxEL1hD7XYa52F6PFZltK92xZ>
X-ME-Proxy-Cause: dmFkZTFdaShpPr0x9wCMnTmtHPdz4EVs9h7PXm4b1fjsaB9gxDkG1TGNYOgeqjXZYMnAgl
 Sunw/P1924EEGZOKDZI5Pggk5pN26aSMCY1YqRPvOSXHExpwngb4frLp8OE3cgqI9yH1Lv
 RAB3H7sr2XQoXVawaSQswfBZGz/7MRpVwgwOzCQYnXuRgX64UXVsFaciohvQ+30L07UzhL
 FOLOch5V8eGTfjZYBxvQJKdAONQ3UHgPp/1npvO+iCtW4P2A/OJHUFLrTJDzgGsiS0OPJm
 2bAG+YaBza4+93BZs3HE1+vVlxlKqcbSPsdyQkZZpA46ZKSSXieRHT974U0qCNZfyHGlQJ
 mOBIqzSxnh+YBmlpNKq1Ux1GfQIMAMGSucKNPxz7BZKahJTVZHdBfKleWK6XmMwdOrXbnb
 0+3/F9Edfuse0smF91KrXgrPpjAGdGxsaV2v1BBnMRuZP92kjUcizoVKuyblc1LhS5wUR4
 dc1wIw4UvahMy7w3tNdvFjFeyQLq261yB6qCLMKroM89PnJBTZMn2/tiSHUWrxQadiKV7Q
 YkBmixS1xjP+vAwWiff1yn7CoZcC2oAGnhOeBk9Cr/Qtc7yLtGcrjR8f6tCR4LLFU7AebA
 0DHaVhZP/LUPBb8lNEjqZLUU1eL+kZdLJKRcJfwxFcPq04Vr/irSwSkycoRg
X-ME-Proxy: <xmx:IloPa2M6VGPKXQLfiFUKw-5nuDgnlWezJfpvwibvWewWUP-gPgiahQ>
 <xmx:IloPa7dtAwpLMQeehzcQlQdqJBg04Wvad_foo0nFdqDznJh7Nrll-Q>
 <xmx:IloPa7Qrpsdg0e-pN1LluMJgRBN0gcl4oD1zb8QTTXeULm487J-7IA>
 <xmx:IloPa5efnrwaVLZRrjJfUjon7Z8WYAR7L0Tju3lcoqORQWiq4jg3Yg>
 <xmx:JVoPa6e5bRVxbT56oMM7kBVdNeTdjAONnJwWXQbNIa2TTA9CDe5dw0-k>
Feedback-ID: i559e4809:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
 id EE03C2F8005A; Tue,  1 Dec 2026 18:37:03 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 02 Dec 2026 01:35:29 +0200
From: "Alice Mikityanska" <alice.kernel@fastmail.im>
To: "Lyude Paul" <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: nouveau@lists.freedesktop.org, "Eugen Hristev" <ehristev@kernel.org>,
 =?UTF-8?Q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>,
 "Jakub Kicinski" <kuba@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Jeff Johnson" <jeff.johnson@oss.qualcomm.com>,
 "Chuck Lever" <cel@kernel.org>, "Michael Grzeschik" <mgr@kernel.org>,
 "Alexander Sverdlin" <alex@sverdlin.org>
Message-Id: <c22e193e-6a93-4e17-a67d-c20c8ea2d5da@app.fastmail.com>
In-Reply-To: <20261201215148.535215-2-lyude.paul@maintainer.cc>
References: <20261201215148.535215-1-lyude.paul@maintainer.cc>
 <20261201215148.535215-2-lyude.paul@maintainer.cc>
Subject: Re: [PATCH 2/2] .mailmap: Add aliases for my many identities over the
 ages
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026, at 23:51, Lyude Paul wrote:
> Somehow in over a decade of working on the kernel, I never noticed there
> was such thing as a .mailmap file! Since this got pointed out to me after
> updating my name in the MAINTAINERS file, let's update .mailmap with all of
> the aliases/deadnames I've used over the ages.
>
> Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
> ---
>  .mailmap | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/.mailmap b/.mailmap
> index 32fd712cc8997..8a100814f598f 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -591,6 +591,12 @@ Lucas De Marchi <demarchi@kernel.org> 
> <lucas.demarchi@intel.com>
>  Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
>  Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
>  Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Lyude <cpaul@redhat.com>
> +Lyude Paul <lyude.paul@maintainer.cc> <lyude@redhat.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Lyude <lyude@redhat.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Lyude Paul <thatslyude@gmail.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul 
> <cpaul@redhat.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul 
> <thatslyude@gmail.com>

It's a useful feature indeed! I don't think you need to list all your
old names here, though: it should work correctly if you just list the
old emails. This way you'll also be able to drop duplicate emails, and
it will be 3 lines.

P.S. That's some really cool domain name you got.

>  Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
>  Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
>  Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>
> -- 
> 2.56.1
