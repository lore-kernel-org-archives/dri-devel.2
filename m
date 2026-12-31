Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D4A606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=K0LFlbMQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55FB810E9E4;
	Sat,  2 Jan 2027 10:48:05 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8268F10E5F1;
 Thu, 31 Dec 2026 19:18:23 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
 by mail.thelittleman.net (Postfix) with ESMTPSA id B940C5F484;
 Thu, 31 Dec 2026 19:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
 s=20140415-thelittleman; t=1798744701;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tQE8Lth+klFQ60B94Kx6nZy+im3Q2kcsZ3t1SQO3kwA=;
 b=K0LFlbMQRN6mYhK3p1qS/oqLMN//fBWg/mWipA+pBbOLmX5VVW86RbEmUT9KaBHqTtUrIY
 eqnGDTxTj2uJNVwTjdrpWk1a506OXDcBdXezOTL7IsC/xUDeABr21QY/mV4VaZ0JS5BmAk
 rsqQ6d+0SxbSvZ+0hD5LOilNN4bzE2Q=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:18:21 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 5/6] drm/nouveau/kms: cache the DP encoder after it has
 been attached
In-Reply-To: <sashiko-outbox-292083@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-5-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292083@kernel.org>
Message-ID: <7c8203cafafdcb0b21f4fe8399f89bc9@thelittleman.net>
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

On 2026-12-29 08:51 +0000, sashiko-bot@kernel.org wrote:

> Can setting nv_connector->dp_encoder before the error returns in
> nv50_sor_create() expose a partially initialized encoder?

Both failures leave a half set-up encoder attached to the connector,
where find_encoder() and the detected encoder reach it whatever
dp_encoder says, and the mstm one is older than this series. Still,
in v3 I'm setting dp_encoder at the end of the DP block, after
those checks.

> Can a lost DP MST link on GSP-RM ever be restarted once dp_encoder is 
> set?

As in your review of patch 4: no, it's left as it was, and v3 says so
in patch 4's commit message.
