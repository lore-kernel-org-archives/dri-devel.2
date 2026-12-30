Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C084606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu1ZlVum
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD8FC10E19F;
	Wed, 30 Dec 2026 17:06:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDBE910E19F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 17:06:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84DDF40AF5;
 Wed, 30 Dec 2026 17:06:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7961F000C2;
 Wed, 30 Dec 2026 17:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798650408;
 bh=CYJIqb3E/DyKK4naMScPCnNwGN4bpL81LV/S5aSxueo=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=Lu1ZlVumatMKEfPd08kyY4Az9Yv3EjyyDooTAXP1ZqfAkWtYL2veLOJTs+hBI1N5r
 36OW8xgK719hISR0R6NSq9jg8TJW01TrXOJ+sERGxPNQwV2pAr3BcGLRQAuj/x/fNb
 +wl33KI4iGbOECHGOZiXaPxNmJ64ezqr2O8gEK6qBsRZxmFAMY5f9cfd7GOGoL8yuC
 mvpJrTK7WpbR7lpZJ2YxWpS9PWjYT1TpslSakLyPZKWnhqORmq8qXcoNMlwDqSxy4A
 j9/jlZoiQ2HhQMbilgjRZM1VnWqZQyA9LtEPN1EbVoIii5I6eo8mOCVBW8FlbgNnhL
 M9iWIZL0JujZA==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Li Sheng <wirsbf@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: fix offset + size overflow in
 validate_export_params()
In-Reply-To: <20261222051820.2519693-1-wirsbf@gmail.com>
References: <20261222051820.2519693-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Dec 2026 19:06:17 +0200
Message-ID: <179865037701.78660.4389923878172098943@kernel.org>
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

Thanks for the fix.

> +	if (check_add_overflow(offset, size, &end) ||
> +	    end > phys_pg_pack->total_size) {

Looks good to me. Keeping the strict > here makes sense
since we can export right up to the end of the allocation.

I also tested this under QEMU/KASAN with a mocked four-page
buffer. All ten valid page-aligned ranges worked with and
without the patch, including the last page on its own.

Both overflow and past-end cases returned -EINVAL with
the fix in place.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
