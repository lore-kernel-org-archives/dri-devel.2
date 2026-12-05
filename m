Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B1D606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 20:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwU3VARE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D109810E2D9;
	Sat,  5 Dec 2026 20:43:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E0AA10E2D9
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 20:43:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6052460EEA;
 Sat,  5 Dec 2026 20:43:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4E31F00A14;
 Sat,  5 Dec 2026 20:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1796503393;
 bh=wmYHE31BrBsIjTlS4IQWuRf0vQQkJrGTc24GqoxmipQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=kwU3VARE3zfM2ByTssRMiNw7MwZq7KZzEx3a+NnlNDuXdGISOqYJWwiaNAqi89zuu
 TVDQs+9FH8/HVtJOlyZyhFvtMjJN+beZNjdJ2Magp7GJ4nBrbOOrvXOxPh4lXMVPx5
 ibrdOTjbBih248PbJk7WdWtx4kbVWA4jk6KsW9dU=
Date: Sat, 5 Dec 2026 21:25:24 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Konstantin Sinyuk <ksinyuk@kernel.org>,
 Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 stable@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix timestamp record release on reset
Message-ID: <2026120513-showman-humbling-e729@gregkh>
References: <20261205063651.2523441-1-praneethb2002@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205063651.2523441-1-praneethb2002@gmail.com>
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:36:51PM -0800, Praneeth Balasubramanian wrote:
> Notes:
>     This was found by an LLM-based audit, part of research at UCSB SecLab.
>     An LLM turned a kernel comment into a rule, and three LLM votes checked
>     the code against it. The fix and changelog were drafted with GLM-5.3,
>     then checked against the source and partly rewritten with Claude Opus
>     5.5. I reviewed the patch and take responsibility for it.

Note, your "audit" was pretty bad, yet you sent out a ton of patches
without verifying anything first.

Please respond to each one, and ask for them to not be applied.  Then
take the time to do this properly, i.e. do one patch, that you have
tested on real hardware, and get accepted, before attempting to send out
any more.

greg k-h
