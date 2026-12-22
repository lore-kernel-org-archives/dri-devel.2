Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914E0606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=jX1wyZgj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=YSNT+i9V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D72910F09D;
	Wed, 23 Dec 2026 08:47:08 +0000 (UTC)
X-Greylist: delayed 663 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 21:31:31 UTC
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B51E10FCA2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:31:31 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=jX1wyZgjHFLDru82Cpta85XB5LohgELdMjhkcYAkMFQ33HNJzyfZTQFY1jYv1dEmAxXgsVsnALaUHgFJe8+zF4ghXwz4AtTeulwzPUluROGuw3iSaUgXMAvjchQoCX3MP6v7U3Q104faPmpPrfRdPH2825somUPQZJEu2xCZet3sGoU3blr86A5mlmTcRYvNUcH50rZ3OzyncgyKLZ+pgQUupi7NRr8xWzSivJeUesKJAWwEEQ1isZKHQC4QBklwQ+x/YNaa6dG0YqO6SZnJAwY9Hs5Sjp4LtVzjBKRsmr5D2DWLKID1Z8qf7/GfQA/1BKmHQfZo7jZkIznyXsWvvA==;
 s=purelymail3; d=kmn.io; v=1; bh=E6XhyoCG3exgW7w/FWVeQdmvjtKqTlNX+sI8PVjny8M=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=YSNT+i9VOemuaGuAXorh1mhV2noP+dIMZp0cfTT1NCc7LBfpyrp3P6GETxUSHKROPJN0ot71ZudS07vBtvQzxO9cw/B4qAd8as5KZc7TSiRX4sDgqAB4zgWGqo8rT3AXUKVtAvXh2dt1/b9I5cFQjgh7s9Fqwh1p3l5WAjFvjr3f3F3riIMw/L8C/icDG/k8OhvcJQe8YLy8cqmsHA70vZZgJ6rAomuGbxW3cF1u1kHUF1hBQolNUgn0mdMAvtvfOrH9Ag9q+mWgHUeFW5nEhAlIp/4H0Kfmue8mxy4fpTs7yHh1JlWAZ6RY2qVrt99mFX0ccG+2wWFu7dCWQWLE4g==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=E6XhyoCG3exgW7w/FWVeQdmvjtKqTlNX+sI8PVjny8M=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1711536098; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:31:29 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] drm/gma500: free the Oak Trail HDMI encoder on unload
Date: Wed, 23 Dec 2026 06:31:24 +0900
Message-ID: <20261222213124.3088120-1-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-285036@kernel.org>
References: <20261222212018.3011767-1-alex@kmn.io>
 <20261222212018.3011767-5-alex@kmn.io> <sashiko-outbox-285036@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026, sashiko-bot@kernel.org wrote:
> Should the Fixes tag cite 9bd81acdb648 ("gma500: Convert Oaktrail to work
> with new output handling") instead of 1b082ccf5901 ("gma500: Add Oaktrail
> support")?

Yes, that is right. The encoder got its own allocation in 9bd81acdb648,
before that it was part of psb_intel_output. The correct tag is:

Fixes: 9bd81acdb648 ("gma500: Convert Oaktrail to work with new output hand=
ling")

The code does not change. Patrik, I will fix the tag if there is a v2,
otherwise please change it when applying.

Thanks,
Alexander
