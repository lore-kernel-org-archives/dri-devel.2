Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529F5606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1fu0zwl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC25110E9C6;
	Wed, 30 Dec 2026 15:36:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5830610E0A6
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 15:35:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ED490434F5;
 Wed, 30 Dec 2026 15:35:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36E641F000DB;
 Wed, 30 Dec 2026 15:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798644955;
 bh=OhFJnxoZ7dY704MjrCm4xPNHW5OWOIg7DBFu0zddgX8=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=W1fu0zwlB72Ou3w45HDkcI7wzC7543MP7WLElkkb/p2dDU4OJRlKU0vAthf0LINIP
 Q/j0HTFrf5p8zxXDHZIr/Lr/h7/BxC97VA1IvtdR/LPAl5ckh2UtfASzBY93meNPEK
 nQ0/kpc48M+ADoRooYour5yrkccjP/4YjrbEosdnCLk9fcGR0FsDLdFA1jIuD/cUpA
 1VDBCtcLysbPgU2cOYJxPS+GYeLb+dNb1z9dkfoaOT4QXDyv7Te27srcHVQ9OBanmj
 teOwS0Q394NVDym6ZKAnSB/3479T2phMIn2dg9AQsW96AQwoLozTYiLCy8WpuSUBO8
 Hd6H60rJ9MCQQ==
Date: Wed, 30 Dec 2026 17:35:52 +0200
Message-ID: <179864495242.1742954.8193109975681154902@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Li Sheng <wirsbf@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix pointer wraparound in CQ and TS
 offset validation
In-Reply-To: <179790636982.778303.16046698881374453185@gmail.com>
References: <20261211154449.3721432-1-wirsbf@gmail.com>
 <179790636982.778303.16046698881374453185@gmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Li,

Thanks for the ping.

The changes look good to me overall.

> -					struct hl_cb *cq_cb, u32 cq_offset, u32 target_value)
> +					struct hl_cb *cq_cb, u64 cq_offset, u32 target_value)

A valid cq_offset already fits in u32 after the new bounds
check, but keeping it u64 throughout makes sense to me.

> +	u64 max_ts_offset = ts_buff->kernel_buff_size /
> +				sizeof(struct hl_user_pending_interrupt);

Nit: How about num_ts_records? That's what we're actually
calculating here.

> +		dev_err(dev, "Ts offset(%llu) exceeds max CB offset(%llu)\n",
> +			ts_offset, max_ts_offset);

I tested this under QEMU/KASAN with mocked buffers and got:

    Ts offset(4) exceeds max CB offset(4)

I know this comes from the original code, but while you're
at it, could you also fix the message? Something like:

    TS index %llu out of range for %llu records

The comment above the check can go as well.

Could you send a v2 with these changes?

Thanks,
Konstantin
