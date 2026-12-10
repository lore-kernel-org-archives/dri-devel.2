Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CF4606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=NyKidrgv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9A3910EDBD;
	Thu, 10 Dec 2026 20:59:41 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8534F10EDBD
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 20:59:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796936372; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=W1Z9Qit0yYaLZ3Y6UxBbJmY+7x1mJVl/ajcuvqwhw919V6ZzV7W0PmKHfAU6oYNrPZSXG+3nMz6UjkHdiAlmotEW6Bmc/sVCmc+9Jg9BE2KRFbZ4Fpo4YSBpLkQzJLTsAAZJmiLHqOFu72UUpJ3RjzHXPPrNuIeJKmzscBrerfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796936372;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=aeGxkNdNdOaym+s/8Td0a6xlEYVV6/59fuzCnTq0L3I=; 
 b=KOH7UPJIhG0A+OP1un/U8TJAhlA3AKmqPLK5VldQyxruwzke0sFoAJonhIk0FUWXpWkOZcXxFrNGqXlS5zjPDlLqVMwSP3+91syTn5lX3gIhuWWGCF/XHQX8KnhxeMVzaF7Q4UGoXv3ee4aVWpEzbtB+BXlTcH2uYjsxyw2S3oI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=NyKidrgvoHOjC+1zQyLLbnCmdZVD2DpVnXZljsVmyWgDTVjAtnb4VW8eTJ0k+QnV5Cn3svz+CFgGSkga7Y5DPAcHNlD8hlu5tLGx9MDdF9vM9VEaLuW0U/u9q4+Xp4Ex1nZdVCPOSNfMqi6HufCGx+ExbueNJ687zNEVOcZkQ0w=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=aeGxkNdNdOaym+s/8Td0a6xlEYVV6/59fuzCnTq0L3I=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796936370879864.0695013342183;
 Thu, 10 Dec 2026 12:59:30 -0800 (PST)
Date: Thu, 10 Dec 2026 13:59:30 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>
Cc: dakr@kernel.org, simona@ffwll.ch, airlied@gmail.com,
 aliceryhl@google.com, Sami Tolvanen <samitolvanen@google.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH RESEND 0/3] drm/tyr: KUnit tests and fixes for the
 firmware parser
Message-ID: <axsSsu5cYBXzBY9w@um790>
References: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.932.31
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:01:36PM -0300, Daniel Almeida wrote:
> Tyr's firmware parser has no tests at all. Assuming well-formed files in
> linux-firmware, it means that the error paths in the parser are not
> tested. This is a bad combination for code that directly consumes
> userspace data.
> 
> Patch 1 adds a KUnit suite for it. The suite builds a well-formed image
> from named fields and checks that malformed images are rejected. This
> suite obviously can't cover every corner case, but at least it can be
> progressively expanded.
> 
> The parser also accepted two kinds of malformed images, so the gap is
> closed by patches 2 and 3. Patch 2 rejects sections whose VA ranges
> overlap, and patch 3 rejects section data that is larger than its VA
> range. Each adds the test that fails without it. Sami Tolvanen had
> already fixed both of these issues downstream.
> 
> This is based on drm-rust-next. Tested with KUnit on arm64 under QEMU,
> and with IGT on an RK3588 board.
> 
> ---
> Daniel Almeida (3):
>       drm/tyr: add KUnit tests for the firmware parser
>       drm/tyr: reject firmware sections that overlap
>       drm/tyr: reject firmware sections with oversized data
> 
>  drivers/gpu/drm/tyr/fw/parser.rs | 379 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 379 insertions(+)
> ---
> base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
> change-id: 20261125-tyr-fw-parser-073e351dc7b6
> 
> Best regards,
> --
> Daniel Almeida <daniel.almeida@collabora.com>
> -- 
> Daniel Almeida <daniel.almeida@collabora.com>

I reviewed and tested all of these on my rock5b with drm-rust-next.
All 21 firmware parser kunit tests pass and tyr is initializing
correctly.

For the whole series:

Reviewed-by: Deborah Brouwer deborah.brouwer@collabora.com
Tested-by: Deborah Brouwer deborah.brouwer@collabora.com

> 
