Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819CB606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ndscwdZQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAB3510E7BE;
	Tue, 22 Dec 2026 20:28:10 +0000 (UTC)
Received: from mail-244103.protonmail.ch (mail-244103.protonmail.ch
 [109.224.244.103])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F95F10E7BE
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797971277; x=1798230477;
 bh=YtvLp4DobTlN+Ux6HZU/+jX/OZXJ4uYn3fgedwjsfKA=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=ndscwdZQy5mLnj5Z5SZolmXYwIYDQIR4eLAiIBdNUVh82BaOYRXU4eXTDVvEudA4y
 hCUqzuNjeAHbSpF39UloWfpld9WUVqMVa9bUYQop/iLiR7CjUnRCy9Pnttr5s5qR1f
 7I5vKWe6Ree8cn11rUcoMM6BNz5dIraQ8yilNJiB37UCe+Wd6x9kM9zrIqjZ3nkCbn
 9TMpVBQ1pzN4sFAmPoZ8V+oyUpnKfTzk4+zmqRPR45S6RdNgwLJL/O4ej1BACxHgQf
 5niXpfSn4lTnfhR7M9OFgWSS02FQxtpcDzmOXmJVBJ/2RgpSs77SCetmokohGSH+am
 fhtPMGKN5I6AQ==
Date: Tue, 22 Dec 2026 20:27:52 +0000
To: sashiko-reviews@lists.linux.dev
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 3/4] drm/dp: Reject SMBus block reads on the DP and MST
 I2C adapters
Message-ID: <wnLo4JThmi8JiGav7U8k9NpkfVJUuTHifjQpHAwZOK3x72_189UbweczAQdsNbf_de7pC3MthSWhgE-RdAxhlTcr3Mkou-9BjvLmFvXj-GI=@protonmail.com>
In-Reply-To: <sashiko-outbox-284856@kernel.org>
References: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
 <20261222-dp-i2c-10bit-v1-3-f08a46b7f6ee@protonmail.com>
 <sashiko-outbox-284856@kernel.org>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 299cd7e2e0aae8e87b58a698d56f785fbbfe49bc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This one isn't from this patch. It's in the no_zero_sized path, which
only nouveau uses, and the code was like that before the series. I'll
look at it separately and send a fix if it holds up.

