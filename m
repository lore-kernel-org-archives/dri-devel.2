Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF07A606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pz7YVroH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D86610F091;
	Wed, 23 Dec 2026 08:44:23 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94BEB10EDE8
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:28:25 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b5f0fe6f68so90166a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797935305; x=1798540105; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WI+nK01WNxDwKJZLnI8XtaPFyWZ+248XotvcnZWU4Sw=;
 b=pz7YVroHkgMhp0UVbAlHSh4Hy2MixvRaRBPNkOvmfjl5g/ECn/zcvc82wAQMeTW8qS
 G6xRLgNAinV9Jndv30kAn9dV4Go3dgJRPKydZTtqtJffs5Z5fD5jzkw8Azce1GjQuFjv
 Sg3pd6o92ceB6GDxFiwVxHWuwCATvFisN7YA7u5CRWQmXjC8yzWDp0oZnWzGIf1EnF2S
 lCApw9A96plbhA8MVTXkQJeDntJjyzH7McJNhJUweRgBuLBUEd7VpV8eKfx4a/TdBD+s
 JyFyjXJ8cKjIwLumU1HUTdXmrIxqpyaqXgy7YneakGLWjADO0o2xgGtF5l11i7rFDjF4
 ZLHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797935305; x=1798540105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WI+nK01WNxDwKJZLnI8XtaPFyWZ+248XotvcnZWU4Sw=;
 b=Ln6A5TF16ToUxyXl5JWzwM7KtL1kpK1kSS/Fzn00wMt9bkeWv8FT5237XKf8BwqruE
 lT1OzxgLM5LI3PemyvstBRN58hT/cuLOVJzYj/NbgIy518G9E97qlp3empp/j7ktGQpT
 71joy1dL4BE2v7viEaIwevHDtNh2FmbBRQdGKm1qwztN/2gTWZ/LY7lKyI7JQoMP+uzV
 4FYSq4tZVRokwA2MWubKZqWrzBtj+ExgWaW2Js0IShfDn7AHfiM5YYy2jvh2jmbwni6j
 inVEFDLo7dZZ0aGwHw69mWiBZbWGsSXnR9m2jZ4PihPfseCRvt3YhrlGk03YqJPPIq8L
 +cGg==
X-Forwarded-Encrypted: i=1;
 AL+hErFKLw6wGSKDxYnCESp/PqxrAN4XgH6AjjmDQ8uPhyc2cfVLdam8UUWyRJmIu5klPwA9YkgkGJYxyoA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEBB+5r+GNm32zDqYN3JfKBfMna5MwJp2eRqb9csnCG1rNr/LOW
 Zi4Mpji0cJf8hFCF9IZfG/F1EPNsjqwhDUAQs8tno3SQlLgPHX+crb4H
X-Gm-Gg: AZFdTZdbKODEjqkpw8XUyDf7jVFtv3v7iVWEdAu+IiJAI9OUp8sCyk0km3/3x9yr30W
 8Oh8U33yuSX2O2XRsdc0DxVa40Tk7OoxGD6PhuDa0TJavpRjARzdJD1dtkJMDNzFX1j3FDBoDyf
 4enSguEheGaFCCxQIUzCBtKpYSIypbxF/KuhV5WUpV2Pz0jkiZCpHw4hNnKkbW4CrA82eBXi7HR
 zvR2kDNMCV1849BfxY8JDs2lX5R2DLSESxe2ndIYlnAFNfO4j573HJ5Swac9fVOg4Q9pFiK/N7h
 rPXt7yUMyO6nrqxWyyyrPpRnXxCouFs1xJb4ZZZR2qKbVjc3AobmDknMEj5yPT8ssoJ1kYcny4f
 BQxcnrlekHdm6qVCnMaoA8FiHZIlhDdm3HduLkws+v8G1x9tPXgECMRgFFaL1WzVMkB/kIKUiYv
 p/2QDPj3y1UvbY198u5mWzxm5Qkg2ZvRKlZMjVC3WSahxFsBzS3coZQWKkdBLIMbQ3Y3SKOso2w
 BhiBRWCZmboWrdEZ31o/qN15bWrrkYt9OLnc6BQMcEhc1HUPbZxB7LT22C54/aXvfCzguKVjKag
 3psMxJ1XjY9Y75gqYT5o6JEoCjEDQuqjB9/J0l4e58EkuP6hV8IBxhCPMEMx2AV7ROft75+j8x4
 t
X-Received: by 2002:a17:90b:4c92:b0:3b9:a80e:6c45 with SMTP id
 98e67ed59e1d1-3bbbb9d8e2fmr2553183a91.5.1797935304957; 
 Tue, 22 Dec 2026 02:28:24 -0800 (PST)
Received: from i ([49.36.209.147]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb75416c47sm11807856a91.13.2026.12.22.02.28.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:28:24 -0800 (PST)
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
To: sashiko-bot@kernel.org
Cc: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 1/2] drm/xe: Re-arm TLB invalidation timeout on timeout_wq
Date: Tue, 22 Dec 2026 15:53:56 +0530
Message-ID: <20261222102401.170673-1-learn.rahul.rai@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-281736@kernel.org>
References: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
 <20261221-fix-tlb-inval-reset-order-v1-1-345ba3e9df51@gmail.com>
 <sashiko-outbox-281736@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should the Fixes tag cite a3753a331989 ("drm/xe: Replace use of system_wq
> with tlb_inval->timeout_wq") instead of 44ece2251859 ("drm/xe: Do not
> forward invalid TLB invalidation seqnos to upper layers")?

The timeout queue was introduced by a3753a331989. I'll update the
Fixes tag to reference that conversion and send this fix standalone
in v2 while holding patch 2/2.
