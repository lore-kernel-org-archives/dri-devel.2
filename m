Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB9E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=D854LAJu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F48310EDE3;
	Mon, 21 Dec 2026 08:36:22 +0000 (UTC)
X-Greylist: delayed 307 seconds by postgrey-1.36 at gabe;
 Sun, 20 Dec 2026 12:12:59 UTC
Received: from out-2uec-a106.jellyfish.systems
 (out-2uec-a106.jellyfish.systems [63.250.43.106])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A0BB10E784
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 12:12:59 +0000 (UTC)
Received: from localhost.localdomain (unknown [178.226.34.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail.spacemail.com (Postfix) with ESMTPSA id 4jsgBY5fKfz8sWQ;
 Sun, 20 Dec 2026 12:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
 s=spacemail; t=1797768470;
 bh=kQ/UwvmG3ecrJ2gDrx0PFTSRqDStG1p0ioiRfTQdYzE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=D854LAJu26U8NUgrkw9B2BOiF0lTbzvgqA6xLpipmDDJ68ivfupOi5NuUFcD9MVcb
 GoDdysmn8EkBd9uQkfsjsxJMl7Ilta1f51MQo7Xr90MHCQinvezE5OAMo0K4RsKvHI
 1j6b2J+B/j1IEZ9utfAN2E2faSnOi7uAgk20hqTul/BR9145la96tz8bu2172iSaH/
 zqREBXuHedjXXazzfDp5C/20uvSQrj6xomisXU/eflCiqlc108f77/J0gy0I2r8dXF
 dflwxSMdP74kyXRV+6guTuxuP0/B1eIdWNsG3Lo/FqMIZClKi81EJMYDXaxnfUo1gL
 WqgsCpygkGP7Q==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 2/4] fbdev: pvr2fb: Parse boot options without copying them
Date: Sun, 20 Dec 2026 13:07:37 +0100
Message-ID: <20261220120737.10280-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <5a5711ab-4aed-474b-9e97-7b3fa1de2682@gmx.de>
References: <5a5711ab-4aed-474b-9e97-7b3fa1de2682@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: github@ilyasm.dev
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Helge,

Thanks for the review.

On 12/20/26 Helge Deller wrote:
> @@ -1038,24 +1038,22 @@ static void pvr2fb_pci_exit(void)
>  static int __init pvr2fb_setup(char *options)
>  {
> +	const char *cable_arg = "";
> +	const char *output_arg = "";
>  	char *this_opt;
> -	char cable_arg[80];
> -	char output_arg[80];
> [...]
>  		} else if (!strncmp(this_opt, "cable:", 6)) {
> -			strcpy(cable_arg, this_opt + 6);
> +			cable_arg = this_opt + 6;
>
> why not strscpy() ?

The copies aren't needed. Both arguments are only read in the two
lookups at the end of pvr2fb_setup(), and this_opt points into the
options string, which outlives them.

Keeping the pointers removes the two stack buffers and the truncation
case a fixed-size copy has.

If you prefer to keep the buffers, I'll send a v2 using strscpy().

Ilyas
