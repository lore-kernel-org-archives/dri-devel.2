Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D63606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=tuta.io header.i=@tuta.io header.a=rsa-sha256 header.s=s1 header.b=04avcj2U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A32010FBB7;
	Tue,  8 Dec 2026 15:43:23 +0000 (UTC)
X-Greylist: delayed 528 seconds by postgrey-1.36 at gabe;
 Sun, 06 Dec 2026 16:01:41 UTC
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 379DE10E35E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:01:41 +0000 (UTC)
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
 by mail.w13.tutanota.de (Postfix) with ESMTP id 5F0BF1B3DD380
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:54:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796572495; 
 s=s1; d=tuta.io;
 h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
 bh=KfC81XLzEwQVoO0QpZD4brLV4V5gSfc3bLbxywwUsY4=;
 b=04avcj2UwF0mpMUCPm0syd0MZ5aCnzZIbBmKUT54kNLZIP5b5W3N4jtBz0bEZs86
 rCncUqBhzBF3tXvs2hXzJSm61BLNgRSHsGbSYLoJWSZ1ib/BkVZA2HdI0fhyMwluxlD
 IEWzi/l8nSaXuhDfMvmKVP3mKgJ/ojNlnMfb6A1irrvUcuk1ihMQm7HsrfUgODuFZ1l
 993Buu2TziW5yRmnTOa2/c5ktqDTarwC5uyB34WPYrqkeVcsCKe5HKy1L69BXFoK4KR
 pRD61HHcM8p3hyhxdOLkhOBYizuC3blp0Ue1+M4NCLtrikIg/UBCRMir7/h3wovzhqI
 nywJh5cc9w==
Date: Sun, 6 Dec 2026 16:54:55 +0100 (CET)
From: jakub_ludera@tuta.io
To: Sashiko Reviews <sashiko-reviews@lists.linux.dev>
Cc: Dri Devel <dri-devel@lists.freedesktop.org>
Message-ID: <P8B2xWZ--F-9@tuta.io>
In-Reply-To: <P8B2dwL--7-9@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
 <20261206-fix-gp100-hwmon-pwm-v2-1-701cd99b3585@tuta.io>
 <sashiko-outbox-252496@kernel.org> <P8B2dwL--7-9@tuta.io>
Subject: Re: [PATCH v2 1/3] drm/nouveau/therm: guard fanboost against PMU
 control and split gv100_therm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
 boundary="----=_Part_158267_764044879.1796572495386"
Feedback-ID: 018c141f50a8b3397113e834a0906b94deaa2c94198f99b0cab13b25f735f5f2cfd390f3e14aa858f30071a891fe6b0d33c13e573f746ad8a177df8974fe63400d:01a2e5ce129657b251f8e4c48ea3ec6443195d22117617d53e385b3c416c452a1e53442ff7f54ebe4c777ccfbd433367af:tutamail
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_Part_158267_764044879.1796572495386
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I notice there is some more hits from the Sashiko bot, i will no longer be dedicating today's time to these patches as a new RCE reportedly surfaced for Valve's Source 1 that i would like to investigate.
------=_Part_158267_764044879.1796572495386
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
<div dir="auto">I notice there is some more hits from the Sashiko bot, i will no longer be dedicating today's time to these patches as a new RCE reportedly surfaced for Valve's Source 1 that i would like to investigate.</div>  </body>
</html>

------=_Part_158267_764044879.1796572495386--
