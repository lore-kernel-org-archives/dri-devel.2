Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514B5606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=h9A26ok1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1727112C23;
	Fri, 18 Dec 2026 08:34:31 +0000 (UTC)
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch
 [109.224.244.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D052C10EFB7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797550510; x=1797809710;
 bh=QRORpNU04Xd4Q03TOhTLXL20wzyViPaywn8Q1AnhtC0=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=h9A26ok14Xj4KmWcZ/AriZ6TGG37Gf5gmzAYH7LP3dvWxNQr2Gw0DsWw5/noA3M0j
 dmaX+RpE8d/dDkhxALLba/z7Esfn0s+Ft1TMyKkbidnB2KbEnHEX9r8/oOfUlx/f+J
 OiDu+uC/C3vnbZebxPC8zb2mzUG0qTPAiw5lCuaxZP3HpixvMc0Ga9czbUKBcUPfC1
 AdYveN5im6+FvKi4gIYpXc7902lHA7KLDQUm2r0OwlPbKARXEwVJZ70lHrO9aHVyOs
 tE6c6DU4uzfLHvU/HC+VKgUz7XTPnNOqIqrYdjU57SU4Bv1nZhCLhETN8Cu77ulL9Q
 DTkAbEx1S9oog==
Date: Thu, 17 Dec 2026 23:35:01 +0000
To: Anush V <j@gnu.org>
From: Scott Wells <gscottwells@protonmail.com>
Cc: "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>,
 "airlied@gmail.com" <airlied@gmail.com>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "robin.clark@oss.qualcomm.com" <robin.clark@oss.qualcomm.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across restore,
 hotplug and pan
Message-ID: <hNbL_gPg9vFrMgYBvCv1bcLl6D9rBh7tyKOYGZn5HWDGwQ9SpDAHT4obcChmKDlG62I2g2_wXBtB45B2zPQFM_kG5PVHBw0iLVZSdFrOk4k=@protonmail.com>
In-Reply-To: <87v74r5zun.fsf@gnu.org>
References: <CV2Njm3wqTLeAsIZWEetxayGjYbUTDFRF7lE3IvQHY03GT9XP763niFFa6-N-3YbDrH-Z5i3Vb_eQ-eg4UKhwwWArayW_cenGEs_e_grLQU=@protonmail.com>
 <yKgOejz9xMMf4TSFg4JImQjsWZbEaXTD2H6DhBrxN0reUgwPgdG7c5FTt6kfmxbFhK7uNmRKsl7Kc7OavS-LQAxkqv7c6wEpXXpOQ5sb2mM=@protonmail.com>
 <jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com>
 <87v74r5zun.fsf@gnu.org>
Feedback-ID: 4313314:user:proton
X-Pm-Message-ID: a84875435e6a9e015198c8359263fd509817f187
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Anush,

Thank you for the clarification regarding the restore-at-last-close behavio=
r and for including me in the v5 correspondence.

Once v5 is available, I'll test it on my physical hardware, repeating the f=
ramebuffer open-and-close sequence and capturing the CRTC states before and=
 after.

I'll report the results regardless of the outcome and provide a Tested-by a=
ttribution if the validation is successful.

I appreciate the opportunity to contribute to the testing of this patch.

Best regards,
Scott Wells
Savvy Mac Systems, LLC


Sent with Proton Mail secure email.

On Thursday, December 17th, 2026 at 3:04 PM, Anush V <j@gnu.org> wrote:

> > From: Scott Wells <gscottwells@protonmail.com>
> > Date: Fri, 11 Dec 2026 18:14:13 +0000
>=20
> Hi Scott,
>=20
> > I remain available to test a revised or backported correction and
> > provide additional diagnostics if useful.
>=20
> Thank you. No more measurements on an unpatched kernel are needed:
> your close after the sysfs blank is the restore at last close, which
> the patch keeps dark, since it records a blank through sysfs as it
> does fbcon's.
>=20
> I'll Cc you on v5. Your open and close test on it, with the CRTC
> states before and after, would be the test on real hardware the patch
> still lacks, and a Tested-by from it would be welcome.
>=20
> Anush
> 
