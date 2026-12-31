Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3FF606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=xrATJKzx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CDC410E309;
	Sat,  2 Jan 2027 10:47:59 +0000 (UTC)
X-Greylist: delayed 438 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 18:09:06 UTC
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D174210E412;
 Thu, 31 Dec 2026 18:09:06 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
 by mail.thelittleman.net (Postfix) with ESMTPSA id 1BD9F5F484;
 Thu, 31 Dec 2026 18:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
 s=20140415-thelittleman; t=1798740106;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QqLWNmFlMJ6MNDD5IUOYvGAoSUqLOHxudD9uvavj1GQ=;
 b=xrATJKzxCW+qAO0EzIEzrXDxpE0NqDmUWhX8/IwqleIbtilB1emOmdg42mmMn05um208aZ
 muteVgCaWruh6t31I547YVjCcnZk2Fl9vb1b5v1NLsxKC0wjCPAUP0xN4r1zibDzFOlu/c
 n25yeW/So3QdKgLzy2cRYNT74B9/NhI=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:01:45 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 1/6] drm/nouveau/gsp: fail control calls whose reply
 went missing
In-Reply-To: <sashiko-outbox-292056@kernel.org>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
 <20261229-nouveau-dp-fixes-v2-1-bd8c7074ad9e@thelittleman.net>
 <sashiko-outbox-292056@kernel.org>
Message-ID: <de17937660084ce854eb8616e752985e@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-29 08:31 +0000, sashiko-bot@kernel.org wrote:
> Should the Fixes tag cite 50f290053d79 ("drm/nouveau: support handling 
> the
> return of large GSP message") instead?

Sure. At 4ae3a20102b2, r535_gsp_msgq_recv() couldn't return NULL, so a
control call that asked for a reply got either one or an error.

> Should this be fixed in r535_gsp_msgq_recv() instead of special-casing 
> NULL
> here?

Yeah, that seems better. r535_gsp_msg_recv() is its only caller and
passes an ERR_PTR up, so returning ERR_PTR(-EIO) for the oversized
message also covers the static info queries, which would dereference
the NULL at probe, and the control calls and allocations that would
report success. v3 will do that instead of the check in
r535_gsp_rpc_rm_ctrl_push(), with Fixes: 50f290053d79.
