Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFFA606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 02:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astolfo.dev header.i=@astolfo.dev header.a=rsa-sha256 header.s=fm1 header.b=Lrs4BVFy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YoNjW2+A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C25B10E280;
	Wed, 30 Dec 2026 02:26:47 +0000 (UTC)
X-Greylist: delayed 395 seconds by postgrey-1.36 at gabe;
 Wed, 30 Dec 2026 02:26:35 UTC
Received: from fhigh-b5-smtp.messagingengine.com
 (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E2FC10E6FB
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 02:26:35 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 339FE7A0101
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:19:58 -0500 (EST)
Received: from phl-imap-17 ([10.202.2.105])
 by phl-compute-04.internal (MEProxy); Tue, 29 Dec 2026 21:19:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astolfo.dev; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1798597197;
 x=1798683597; bh=zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=; b=
 Lrs4BVFywXFWNIMqXtzU35cfhxPCc+WtZdrEf1dB25sAsBERefVXuofRqgElNPNM
 eDrcCpRC9BddzhI1iT/v/5mPKL1ePaukHnn//EVZKKusW0jzMqO/UrAeiVhyBOdc
 evwMYkXmd4wl6VoilMrs7oa3i3a6ZGEn1W+SW80Qf5RAj4AePBZPCi5U/bIZEo35
 Lvpz/CkRXdMLW9dXANO2+XV+HeHEHG+xsKqoC2Q03ZKC9aZHuqADlSBOxbcMUOO8
 KJNcRvzFIgpMoubneyaXS445dbvCliHFhyWuv9nct1XDKFtN8cg2a07Lw6XiF7FX
 wruthBV1F+M7sYImkaoiMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798597197; x=
 1798683597; bh=zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=; b=Y
 oNjW2+AYRyYf31w5vyH9mNKvQOABQLbip7prSkghQ8Do25KHlrY78McIscCAmexT
 WsJ9tc+c9vfRhNC5u2bftPPDXp9ewvoobEH85F6Avy6D7kyHqCNgOmCkpra+JL6D
 2TCE7irV+BOlddyxTMDKfyJys7Bm8YgWI5wgIMpFUcGC7yMzXBrVRv1PB7yNLLIZ
 gaeh3Z8v7lgYLsoKxbjgRNMFgu+xPzUqI4LCcyzg15NVstiioWolkgrBtQt+Smrt
 yAW3gaBUY/Im+s0QUJXMVfEVTDkkd9c/afdCn0Vg8ubGwRiL+EVpzBEr4tdcAb/5
 qvMDnGs+N2b4JQTT0ac3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=astolfo.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798597197; d=astolfo.dev;
 mf=PGdpdEBhc3RvbGZvLmRldj4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm1:rsa-sha256:nWVZYBGkM/XdrNlnrAwUxpuHYh7wVHPr6yyTz5uP5QHQ+/D
 7n/dPAtAfzCqMHffbkriHSgFzZkWOuEZEPI9WnlK0WClfafy7rdZ2lS8mZnf1hgz
 2X0KxUcOQUgdvQ8FIhELmyAqBQlcCdwdetmWuvEiNVuqPqKoYPVz8rAp3F3XaW7R
 pX5PXkX3u1n6gS4PE0I930+ti7pppcSQ+Br1CsQhbVGDYsJlEDiFcNAjW5oQXSm1
 rUyIRwqTdn0aUPoC61SwIykyVK2dLMEWE05lhxt34ZiSswP55sK2pp9tKm8+d8jV
 WIvJFKJQ+8OoDOtIkOmPqDlwaf3qbJ7F1lPP0AQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:SWEvHsF9uUV5MVVI471vnyj8ykzm//WO96PHD9+YGKs=:zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=;
X-ME-Sender: <xms:TGo0a92J0O7kYUO6aAMaQIpoRbavJDuy8Qk7qhDlFNs9lAJLZYfz9w>
 <xme:TGo0a-4U8qMm3pAivlCdNXMqhr-Eb5ENHIjdHIj4E60KTBUxpES9SNNdJLP609sBT
 yc9mvOZCk5474twzcoESZR7lWDozD6xVdXb0RV_rV2Os8LQg7fJ5xnO>
X-ME-Proxy-Cause: dmFkZTFS5CWRz2Y0ZROTSOjaaInQ1hyVnGYo8QFUmM3yUX5KsC8bmL/iGh4hk5CLkgZ2Qk
 DlvKJ1XEmJX8NiJwPHv6dbOKNeX4MUPjw9AW7FrxfyO2DU1L3yyZoQQ8/5jwOOrsoUiJLD
 a2GNPI9RXbM7mqrj5SZ+ybwSte/qFWjUBLHD/aFtBLL5vYu3jUw0faEB2sbdWJ1y2xXVt3
 QkHofyEW/V/S5JiV1kG62x/OZthXzOiUNHYodtA3l2UY7R2f8/Lg1cq4StnN3aY3/lLe4y
 lAZBovXS0u9fd8KngmIsGXkBJZVmkZOQi0H3+ciKwpEOU+qcP8FXLT9APwSCC6Sm4y2+df
 tN0xB1M++I17RJyLUNs9z2hb3PSLVrMfB0WhnBY5zhohkTx4czR+ogFilKObVoOUcQrAWb
 JbyYxL9lUJf2HXxVbc6b5ICZFSbiRwdYgzw77h+34eVoAngNt5KXQCGRwVqkEqvbw9RStv
 THgQ+vtyIBNlN8vYXMSGIc8hvmu6Utz15MJk9UdXZ8eTxUIImyteBwYvIkum6QCPTpfgd9
 bpjgmf5t3FJ4q1UZOXiXl4GBMtZIr2s9dP5ovmYEBi2a3HFS2zfLwjgQ8Ww3GtYcTtZ12j
 YQGqdz9IMNTYrmU4O8UR8pwKxVuTLCO+ZnCgl9WkYuJ+INwr1KHm2IBL3VeQ
X-ME-Proxy: <xmx:TGo0a08kAYWLeCHEEJIN9dTw5yzg6Q1MmEcpRPjkog5PlWVyQdHraw>
 <xmx:TGo0a4jaIGAzWMEwOX2hlb2FjNpkHxK_wTra-08rBPBbxYOE05YA1A>
 <xmx:TGo0a1Z1BKAh02A-8xU-4GawBaYAoI9-UX1KD8ve3WcY3Y_I5AwV3A>
 <xmx:TGo0a992RxVROOzNw-WhGn5zEdS5XfdNL-M2poGZ32LGM6QInt6d_g>
 <xmx:TWo0a5hDkwIA7kvX3qxDBScICs-5uzN38baqEZsXOELHbx7gy-h9rDuh>
Feedback-ID: i353e4863:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
 id B4454C40071; Tue, 29 Dec 2026 21:19:56 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 21:19:36 -0500
From: Astolfo <git@astolfo.dev>
To: "Harry Yoo" <harry@kernel.org>
Cc: linux-mm@kvack.org, "Andrew Morton" <akpm@linux-foundation.org>,
 vbabka@kernel.org, hannes@cmpxchg.org, nat@pixelcluster.dev,
 arunpravin.paneerselvam@amd.com, corbet@lwn.net,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Message-Id: <0417d141-c815-4265-be90-ccb4cc541c9f@app.fastmail.com>
In-Reply-To: <azOcmZFU3T1QxeIC@kernel.org>
References: <110961a5-bc9e-4be2-bed2-10c3d8895a23@app.fastmail.com>
 <azOcmZFU3T1QxeIC@kernel.org>
Subject: Re: [RFC PATCH] mm: include shrinkable GPU pool pages in MemAvailable
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:15:11PM +0000, Harry Yoo wrote:
> You cannot contribute to the Linux kernel as an anime character.
> Please provide your real identity (as mentioned in the process
> documentation).

Thank you for your response. I believe you may be referring to an
earlier version of the submission guidelines.

The explicit requirement to use real names was removed by Linus
Torvalds in February 2023, in commit d4563201f33a [1].

In particular, Linus explains that "we've
always accepted nicknames".

The current documentation only requires "a known identity".

Astolfo is my persistent online identity, which I use for my
development work. The domain associated with my email address,
astolfo.dev, has been registered since August 26, 2020, as can
be verified through WHOIS. You can also find me under this
identity on GitHub and GitLab.

Accepting contributions under established pseudonyms is an
existing practice in the Linux kernel community, with examples
including Asahi Lina [2] and lollipopkit [3].

Is there an additional requirement that I have overlooked?

Thank you, and happy holidays!

Best regards,
Astolfo

[1] https://github.com/torvalds/linux/commit/d4563201f33a022fc0353033d9dfeb1606a88330
[2] https://github.com/torvalds/linux/commit/80df573af9ef3aa63e1bacb6e17d57a7cd69afe2
[3] https://github.com/torvalds/linux/commit/3a3d93070c5ec8b8049d57025987ba313420bda9
