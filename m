Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BF6606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SvI2BQTv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 483B110E92F;
	Mon, 21 Dec 2026 12:59:43 +0000 (UTC)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DEC710F5DC
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:59:36 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtJHn3nvrzMlhw;
 Mon, 21 Dec 2026 13:59:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797857973; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=GuDMHtfKOwe0Bje2LY6lhTDOiRDbZdOGraN+FYQ1ppE=;
 b=SvI2BQTvw8+Q6bEGpGwCQsGKpo1FUxhyHnn0xc3l/Kgg5HKihb0PXkuxqAne6QirAFeKpW
 AfZ4VmsWO6l0qhyxdj6IJ1s8L7/9ixIZDTASYnuxgz6NqO4Tqs57UvXJhB0K+it9is7D9H
 Sj54n+mJI1tLUXxfAZyiDfkeJXS7Y80K3X81yTwtDhgIUwult6+MtCFs/vK3ql01JJIYd7
 Yq5epqNC353xVXiAp0Sp0x3DCwLOL8tzVkH0ZD1luqU7mS6pnCnWelhsHUE3QGx3DOUqfo
 jM0yuP/3j/tCFjovna07lJ3YEhJ5xeXFwG+z5/ayZJEFn06A5gEFRbxMHkgZ0g==
Message-ID: <09c0975be88d4d5d228357a462ea4a88642bb629.camel@mailbox.org>
Subject: Re: [PATCH v2] drm/sched: Use READ_ONCE() in spsc_queue_peek()
From: Philipp Stanner <phasta@mailbox.org>
To: Yi Lu <cod2643377464@163.com>, Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Tvrtko
 Ursulin <tvrtko.ursulin@igalia.com>, 	dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yi Lu	 <amatri@whu.edu.cn>, Jing Chen
 <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,  Ruichao Liang
 <ruichao.liang@ntu.edu.sg>
Date: Mon, 21 Dec 2026 13:59:28 +0100
In-Reply-To: <20261216101125.408-1-cod2643377464@163.com>
References: <20261216101125.408-1-cod2643377464@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: m3kob83siqiqi6jbqrd83zfyqfi44cc8
X-MBO-RS-ID: 718a7f1ad89f613993f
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, 2026-12-16 at 18:11 +0800, Yi Lu wrote:
> From: Yi Lu <amatri@whu.edu.cn>

[=E2=80=A6]

>=20
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>

This fires warnings because the rule is that Reported-by should be
followed by a Link: or Closes: tag.

If you want to acknowledge your colleagues, you could do that with
Suggested-by:

Or just a Cc: tag.


and btw, please wait >24h with submitting new revisions, so that a
discussion has some time to unravel, also with people in different time
zones; and to reduce noise on the mailing lists a bit.


Regards,
Philipp
