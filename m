Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE02606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wz6dCtf/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF3BC10EB1C;
	Sat,  2 Jan 2027 10:50:36 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA37D10E121
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:19:43 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bf3f0d44e6so12862435e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798683582; x=1799288382; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GIRYjjj1CnQ93m37fnGFrTi0MCPXOVfRLtqAb0kOnyg=;
 b=wz6dCtf/87gUGdu9XWn2KHlEZjvR1LvLiwuIpK8M25P4Lv5WPaYNdiElDXIVCCdvEq
 qLG5np2JeZium80GF0c+5u/AvdqsIumx7FK4JH1AkEEH5EgW3GQ3JDxUd8lCN+RGXmGd
 88dNg7guj35lJQ1nK56Wx4kBtOIfJRRyLihWx0nG/6RakRCA2dWzufCGQ5kaIO0oIfTZ
 sZ4vb48JAI3RqEN5P5x6hxWq9xn1o8Np1T9I29aGchevCL565XUzRXgL6DEpavm4FAFn
 w5df0UX8Xj7Ixk1vU8MGEd5OWJqI0nHzaVHAzwsNvNe3xSwi0W/GrP2IHCTtzvCdmts1
 6qGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798683582; x=1799288382;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GIRYjjj1CnQ93m37fnGFrTi0MCPXOVfRLtqAb0kOnyg=;
 b=gf44K6ntJ4jgP7R815PnAJ+wtIY/7qLZHDCNA+10gE/FABlv7EVVEn6Uu/C8IUmQ9M
 WlK17mqSdl6ZoqMSK38kzkbBUsmD7dKNzyDokG4vXgakYq11QGcbF//VQDKAy/1FxRhX
 3COk+EjVEOcdbJu27hcLjDhVILdII0TCdBkMLWEYepjGtHzbGL11fPA7dK2RJllLwL6Z
 vrXfwsPeZxwD9IaENS8hlP3zqdV3y+IbRy9kILyhXiG4vUmmc0IdP2bSSWDmlqZd4cfO
 YRSPKDCGx9HfSN6mRMULJPJabz1H4gM3K4qC1CNETMR5Dr2N+NGbLpJ6VvKOTCRTuwi1
 lvxg==
X-Forwarded-Encrypted: i=1;
 AL+hErG72P/xqYVsAMkHHNAPxXE4pCs8RECqzHXBZdIdWimvj5ahIyve8NEynjHLRcGdqHckiqeDjPPWqQQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFaKppi6Qfh449+Vffm/HjECvrKfH7Eao95jDdfojI7Gn8aa4Ex
 UitqbWYvBP7WqroBCcy7yEUxXg28H1FevR2X9MdIemAZBohQwBxGeZeP
X-Gm-Gg: AZFdTZc9ji0UCNgGiG1E0Qhy5NiGhOXTN5CqR2Rkunw3+fnJvkncuHkQRXzoTGtOd6X
 PS8q+u7Jjs82UhQdFro34ZOnnPLuXGfGQ7UURVofC49D+cQAeL3vFgT8xvX3OSZGbM+TI55PyzM
 poXx858SKNa1/seYq1E83+yFKT6y6RMSDgkJKM5FNzX68zEiJh2IitGnnUERfqTCV0DVIQ9ZXE9
 Do6A1T+lhXPBOBz8Ig/FSjMjUMHT0sPi1vOxa+o59aVJTeAnula1ojswqZtuu8jMncG7nsV7diB
 Hgd7pkFcMMHpVlSsPEeGuWNrHOqzrvWLIvCyd3MdkP2tX28krdv2wc9WUDqFgngFn05L4yIvvmM
 KVQgBn6o1WYK1bDseJyRzUqobPuvgDWCkJBIMAuJIbAlSFhqFEY3exZniBDSLjbUMpaZ8c9Y/Ta
 9sE5l872xeb2eYovCUPmHK8VuysTm7q9X9cZsQbw563BJiVWciy8Xie191eeVhBjbSVGMlh2ZwD
 ZAxwmt5YOAdY61udamwAQdRZo26hZwCoi/ztGoosnC+LhVR3alLWGz7D9hKluTh/YCY6dg5MvpI
 GuOqvubAb7VAxfP/+SD3+o1j8RFHXXCnb5LtAQ3Mn8Nkj1iC3Ip0Uc2HkaiCtf+AI3xMG5yl9at
 t37cW0k1RzufBC1WkQo6JM2vZ8tNbiuPBR4gw8sN7ai+e8c9hpU5AZtA7c3ZFX6EMtwRbAA2Rhd
 b6
X-Received: by 2002:a05:600c:4e49:b0:4bd:c0f3:c07d with SMTP id
 5b1f17b1804b1-4bdcf88fbaamr452407835e9.6.1798683581528; 
 Wed, 30 Dec 2026 18:19:41 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de.
 [88.99.218.47]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf43731596sm59832995e9.3.2026.12.30.18.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 18:19:40 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: deborah.brouwer@collabora.com
Cc: daniel.almeida@collabora.com, aliceryhl@google.com, dakr@kernel.org,
 airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] drm/tyr: add missing newlines to log messages
Date: Thu, 31 Dec 2026 03:19:37 +0100
Message-ID: <20261231021937.1075676-1-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <azV8XFvlW4uI4ULd@um790>
References: <azV8XFvlW4uI4ULd@um790>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026, Deborah Brouwer wrote:
> I'm not sure this is correct. For example take the dev_err macro in
> device.rs. It calls:
[...]
> And in vprintk_store(), the dev_info argument is always non-null along
> this path, so that the LOG_NEWLINE flag is added automatically. And once
> LOG_NEWLINE is set, prb_final_commit() runs.
[...]
> So I don't think these changes are necessary? Or perhaps you have
> observed some different behaviour?

You're right, thanks for tracing it. I checked vprintk_store() and the
dev_printk path ends the record on its own, so the commit message is
wrong: nothing is merged or delayed, and I haven't seen any such
behaviour.

The only remaining reason is consistency with the C dev_*() calls and
the rest of the Rust code, which is the same reason nova-core gave in
commit 654826aa4a8f ("gpu: nova-core: add missing newlines to several
print strings").

If that's worth having for Tyr, I'll send a v2 with the commit message
fixed. If not, please drop it.

Thanks,
Bohdan
