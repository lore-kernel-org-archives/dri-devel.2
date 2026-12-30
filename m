Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433CB606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Ow/Bqz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A457D10E6BF;
	Wed, 30 Dec 2026 16:48:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D099810E66C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:48:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B0EBF605F9;
 Wed, 30 Dec 2026 16:48:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5111F000C2;
 Wed, 30 Dec 2026 16:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798649295;
 bh=Hml7TEAUG0pDKhb5D4PCuXz1BzGiMHn3fWtFF8R8m94=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=e0Ow/BqzgLUuIuyZY09ktgpTCPx+4aOjJzhTOeDiRsApCTaoragcR/UR4gfCKcGyr
 5BIFg+uZTbsBSFGmE5KoIb9aD4Y/h7kaT+npQD2s0HjSbchzz7kb3OAa7w1u4/G1OX
 q2JcjduapdYYYWlWtuk7Cx0PJOV3NM/sL1iEkWzUf/r6+A9XoW6mdpWgGaNPmIZJIh
 U2YuDtgZAPKDnQdsTtL+1j04J4jdh6j2JCEncKz0g66lx/Jwsfoar5FaKvdSbA210z
 0GRAeL93g3ATVhs2Z2fRrgvbnujmx3pDP/O2wcUcMSX37esHhVl40ArPQIhkrz567R
 HM0p12mue/u5Q==
Date: Wed, 30 Dec 2026 18:48:11 +0200
Message-ID: <179864929150.1755187.9929743616416054399@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Li Sheng <wirsbf@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] accel/habanalabs: Fix pointer wraparound in CQ and TS
 offset validation
In-Reply-To: <20261230155530.2082714-1-wirsbf@gmail.com>
References: <20261230155530.2082714-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Li,

On Wed, Dec 30, 2026 at 11:55:30PM +0800, Li Sheng wrote:
> Changes in v2:
> - Rename max_ts_offset to num_ts_records (Konstantin Sinyuk).
> - Reword the dev_err() message to report the out-of-range TS index and
>   record count, and drop the redundant comment above the check
>   (Konstantin Sinyuk).

Thanks for the quick update. Looks good to me.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
