Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C6B606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=yPfdW68d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA29810F552;
	Mon, 21 Dec 2026 11:01:24 +0000 (UTC)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC8E910F552
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:01:11 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtFg73s8FzMlHW;
 Mon, 21 Dec 2026 12:01:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797850867; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IT0cc2oneSzEbU50HCIBGH64/8C1/Fg7xVY9jo8QttU=;
 b=yPfdW68dbPx0dI+GO91hNE6CZ2zt+eDxVkXQGmYCBdxVFIN2dg/7bwj0O3PGQXSZK1Psuy
 S8lpN0ojzYO7TetMs/E6dbSz8acuWEDYwpm/X6N8EMaPh298L6JH3wIDlTSJYcgvEoKN/6
 krHxk12xOunvT+OsHw038mhITaBQf60ULK3dF+ycQyLuOtvCNNSN2qg+3POT10f3FBjYMb
 QV1ws5y8jpTNEXnMMnMyWoBAG/nDzeh3rwQKDdowDGOSdyqq6sQR6G13tG9UAg4kTn4LqN
 izMfexyw684AX/6DO+tUWwJavIRIggDCE6wApmgecpn6POtpdZ5xpBKrtiTsxg==
Message-ID: <38ee92fbe4b73de437be6cdcdcc782618c4d563a.camel@mailbox.org>
Subject: Re: [PATCH v4] drm/sched: Preserve entity->rq when no schedulers
 are ready
From: Philipp Stanner <phasta@mailbox.org>
To: Li Sheng <wirsbf@gmail.com>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Philipp Stanner <phasta@kernel.org>, Matthew Brost
 <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>,  Christian
 =?ISO-8859-1?Q?K=F6nig?=	 <ckoenig.leichtzumerken@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org
Date: Mon, 21 Dec 2026 12:01:04 +0100
In-Reply-To: <6b24eb06.c4efa647.11aef8.5cea@mx.google.com>
References: <20261207112959.1981265-1-wirsbf@gmail.com>
 <dec331d0-b893-4be8-acdb-a80abf72ba0c@igalia.com>
 <6b24eb06.c4efa647.11aef8.5cea@mx.google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: xxtrtwpfracign7etq64qerikoq3tz5x
X-MBO-RS-ID: baef98fdb9840dcbc23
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-18 at 00:12 -0800, Li Sheng wrote:
> On 07/12/2026 12:49, Tvrtko Ursulin wrote:
> > I think this is fine.
> >=20
> > Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>=20
> Hi all,
>=20
> Thanks for the review, Tvrtko! Gentle ping on this v4 patch -- is it
> ready to be applied, or is anything else needed?

Nope, just didn't see it.

Applied to drm-misc-fixes

Thank you
