Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC241606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1NvU1gW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F084710F199;
	Mon, 30 Nov 2026 15:15:36 +0000 (UTC)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com
 [74.125.224.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CEB410E245
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 16:32:28 +0000 (UTC)
Received: by mail-yx1-f48.google.com with SMTP id
 956f58d0204a3-67db1f6f50eso9875457d50.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 08:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795969947; x=1796574747; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e3vqGzVoTMFJdXL2/Lpg+sGLjdaUvUH0KYu/fFOHmAc=;
 b=o1NvU1gW4h4xbvJads1gBR7zys3vsD7xKySPngMXNsxuMc2zjUuCvAe5tFjD7qdKJ8
 ZzZRn/aVsh9u+SUvdAZwACt4ebfHrLCommCXzVmMaMBdzbLAPzBj0iWrCVgeL3aitTr6
 keRRjftIxR+QoW3SgPQpTIw0QxZ0IISJV/q7CpwzHe7UXwz6+y2fNwE9qeBKi6gluW4v
 Vd6ep+WLbraCCLOEQA7Kw7AFqRSbKIymAujbp2AZfs5NFvPKjzFgJ/HI6ZsZG1QJojkY
 5/wgq4jStkHDPwGDbXgZDmbgTssMWPjgINHtXX+o8O1IIXDu9Vk+JSxeE/LOif0lTdZ1
 yGrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795969947; x=1796574747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e3vqGzVoTMFJdXL2/Lpg+sGLjdaUvUH0KYu/fFOHmAc=;
 b=lM82ReZl4m5Ahb7c9fr04w5xy98tvrItUK6WbsaMWTxsBvHJj6M7BcdUcoWWntPtC0
 uKUocRHRxXYqvJ+ccBG1CCjPePShHwucgr+tMpPNKZqAgrCa10iQq4ui0cmBJ1a8vBz6
 uAbe/YRm4giCQb4gDnai7cOp7TWTgEiUrWv3cmD/pEQSn6ymD2bYfk8JSExgqgce98Bs
 y8XXSpGWN94xls9t0yE54N9e6NQCNRYBROaYGzWaDMwhdiycGq2CvVSJNvrdC7kAapIK
 4gs7Nk2akmqoEVbie7nOvC/UQYUM0FXEPqgG+kmaZVyHExUcpR4zrUnhTkePqUMlgLkp
 uGVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHhKTaCRKgYytcUDYfa8v9Hh6AqiZia4XMaTh/Ce+kk+Kh7szg64ku3zIxigj0eJcSXwLpI41QOo5I=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/r9JpSbvsn2qr2uUnOxl7R7bTDekS4ua+foLf4t2KBfHUgbXOF
 lgKz66ZtECMTTMxgObWo3w0JJuvwe7WV5jKj7yyemVr8bl62YRzTHzSdgfrc5BCycIv6tQ==
X-Gm-Gg: AZFdTZcQXbQeYiRQeMmSK7RL2rLtLHAUXOmZQ8mcJ3tzn+9QCxIbfC3Xr4Mzj/uihGA
 kbZ/9n5UGzUdzTMEcvbJEmsMaikqmP43p76/jbK5in2G36wDGH8maxzpK1gXh0Tm25UH3uWAagg
 J50QRHqR2+vEdgs48WCsdv4X6c6HXV3HH1QnXtaU+APEFaLOXJqXKg0cAixpuUAdp9L7ghYsSHU
 8g3G9k1HOY8xfWtm1lLAB1+hdCrJo03RG0M4XtahkXERf0C3SQLj9IzBadLE7buEudXFg1qe5sO
 33ilUKs8CfzQ4TbS0Wyt9rw7P/WHeIPcRVD+pyY8oS+0igR6ibdvt7uHQPW2LBADTXxoC9XIa+A
 tk/VAVHIfGNGurFRRDgaJG+VsbTh+DZzXNNNh4OblJqLGhsqQi1mdIiOnnfYvbN6xgASoAnMhU3
 6Fl2M4+rjBC43/d0rq4wGjj5W667RRZQm03A0NO6VD7KF8Ljvna+Yf6HBMdGEDZrVo6l+wpjf3t
 JVulmVvEICyyxlQSPUcXRqGH+QhnRZYmQUz2QxL7fFxbz4gROhM/iYa0H1NnkAcHFC+EgII/TC6
 g2/Zr0fcZ6N6zSpiW1x9u+WnLDM5HSHuMVshcfHmYmc34aWCMDxQ51tT9mPKZahg/gqkvoLC82c
 qTjZB09usSq9o7Xim/rFLQd4+w2+vzYTYGoQKOkXU5yRqYmVi
X-Received: by 2002:a05:690e:4849:b0:67d:bd5a:cf4a with SMTP id
 956f58d0204a3-67df42d0aa2mr8072196d50.5.1795969947108; 
 Sun, 29 Nov 2026 08:32:27 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net.
 [9.244.177.183]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df33b8352sm13719654d50.21.2026.11.29.08.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 08:32:26 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [BUG] drm/nouveau: headless un-POSTed GP104 skips DEVINIT
 (nvkm_devinit_disable returns 0) and wraps VRAM heap in gp102_ram_new()
Date: Sun, 29 Nov 2026 11:32:23 -0500
Message-ID: <20261129163223.328088-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179594955210.39675.16344785212874947048@gmail.com>
References: <179594955210.39675.16344785212874947048@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A correction to my own report, before anyone spends time on it.

Point 1 is already changed in mainline. I read Linux 7.3.6, where
gf100_devinit_preinit() tests the return value of
nvkm_devinit_disable(). Today's mainline (4f069ab1e) tests
device->disp there instead, so the guard no longer depends on that
return value. I have not tested the mainline version on this card.
7.3.y does not have the change.

Point 2 stands as far as I can see: gp102_ram_new() in mainline still
computes (size - rsvd_head - rsvd_tail) with a size that read 0 on
this card.

Sorry for the noise on point 1. I can send a patch for point 2, and
can test a 7.3.y backport of the gf100_devinit_preinit() change on the
card if that is useful.

Felipe
