Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F51606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HePgZjVF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7558510E3F2;
	Wed, 30 Dec 2026 18:39:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50AEF10E3F2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:39:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4E96F612E1;
 Wed, 30 Dec 2026 18:39:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653281F000C2;
 Wed, 30 Dec 2026 18:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798655963;
 bh=+aFprshcaIfs9TxvH5lOrm8iTMk3vObPry8tT9kSdQw=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=HePgZjVFBkOLoqgExmnvgGoDWW2cKuUT/6FVOwwAQWTEXdGEkBY78ggjPfmEviRJI
 ir26vT7dRLQwPFzZMaTmDlPDeMOAGd7lyWbbuldfOObMdFfzzPOHhbDeyxno8n6uZq
 07AYvPHqpRe8vSC3I37svAgMnlTHgi5dXYoJE8BjzIQFVrDAmdx2PfXCShbOoBhROd
 w080L63GqqyKVC+TUtjjUWvnioMg7CzWZMnJKKvRVF6yTixvIb1E2NZLsSZk7tPVJK
 W9ZByyU75rfqlrtO/AYS/hHgqzr+g6G18C7To+l3CymOghKBbOBG6h69QhKmbFtOUA
 MtgZ7fYhDZqxg==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Chengyu Liu <lui2012qwq@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3] accel/habanalabs: disable pending-reset work in
 hl_device_fini()
In-Reply-To: <20261106120545.2352844-1-lui2012qwq@gmail.com>
References: <20261104095159.6487-1-lui2012qwq@gmail.com>
 <20261106120545.2352844-1-lui2012qwq@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Dec 2026 20:39:19 +0200
Message-ID: <179865595986.1326.13550159091690518541@kernel.org>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chengyu,

On Fri, Nov 06, 2026 at 08:05:45PM +0800, Chengyu Liu wrote:
> +	disable_delayed_work_sync(&hdev->device_reset_work.reset_work);

Keeping the initial flush makes sense. We still need a pending
retry to run and drop in_reset.

We also rearm the heartbeat and enable firmware events after
dropping in_reset, so it makes sense to wait for the worker
to finish here.

I checked this under QEMU/KASAN with a mock reset worker.
I haven't tested this on real hardware, but the change is
limited to workqueue synchronization, which the mock covers.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
