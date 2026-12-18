Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D07606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 01:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeoTvL/r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1489A10F1C0;
	Fri, 18 Dec 2026 01:31:41 +0000 (UTC)
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com
 [209.85.210.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A3F910F1C0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:31:34 +0000 (UTC)
Received: by mail-ot1-f42.google.com with SMTP id
 46e09a7af769-8652e4a214bso107864a34.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797557494; cv=none;
 d=google.com; s=arc-20260327;
 b=ejYTAfmIw/O31rB4N4kgVM76vxyPUeuQslvC3f8v+x5x6ykwrjlHA2YSYMk+ivY9kx
 InwiplRu2duAYzz/ns8qgInjLRMi+8cngFlJ8giEsdzeI28wGjzRCFSRD5rCax6Swwhv
 /8e0901lq29ok/mSAuYkZ/2LPUwsSo6BILpYJ9SGPfYsthiD9bXygoo3dkVvAVTxPf/e
 M0xi3XnwInZtB0kVrAzIbni9ROx1YoZchrCWTHSpnlghUdWF97HoMJSlhTshstUzYCpW
 2roJLSJAiTmbrUfunAlBUH877IDIk8z2RrHgAnalgUkqiM3Lnr0qDszlBYyw8w/rIq9S
 mALA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hW1gboe/ad5pcpwW0Ndxp+lr1Yo9thzXL43o0MJGoJA=;
 fh=CZAakdDhA0T3XxNSLeGAvk0ksMuQRlVnTk7PXPtSu5Y=;
 b=CCMXceMx0jyHRS4c3TpGTumhjvhNHZ39Ti3vBI1WelL1TL4efU+/vcTemealwL4g0L
 KskC//aqiEvEByoP0StXk3P+2mP7OIUFEFvsD88/U8Pgh9KkxpvL453J08tUluaaj6h9
 1omETTh57i+H2Vj8sTmVDU+FIVxYohkIXtVTPFFwiEuYLEGc1lu9kewNZ439Zj9OBnm9
 ijQtBk5UTdFYK5KCXJGYJZ6WB/i7+jx5Ok//W2+heh+IigBBYiilH8Zs2Hl7z+WKD37q
 LjuG4IkQvZUyXVcyezqExlDYKTuBHHSjA5FuOuMVNsAa4DlJxI7vZZw05swnXQK1lwiQ
 alWA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797557494; x=1798162294; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hW1gboe/ad5pcpwW0Ndxp+lr1Yo9thzXL43o0MJGoJA=;
 b=KeoTvL/rm3CkXY+4oWJvJpLsihlRAFNCZe9LBf/cx5uK6s6kp0bUudrYQZsq0mk9RC
 taxoNOoYfKa/ZLl2f/kTT9LLfMXxF+cOFqpXd2jdfACBqA9c5ZM2+ZhMMRdD7zQJFwdr
 fBO6ndPrRYuCsfgNxpWnUDSJcQpxM8rYc1fp42Vadx+MjwKodM1WWGQHYqP6r/ItMjpO
 Jf0isHseNtyUuUTuf21oCmVxEiFJaM+iyyGQCYMAl6Ns7uHxfuIxcZlqyl8GTt7HEptI
 MGCXOLjbva0eJ1T30e6C6DlZnJvvN8WOvBKtrEC08v/egcZoz7VvyWjAQdPBauptK1MV
 frjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797557494; x=1798162294;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hW1gboe/ad5pcpwW0Ndxp+lr1Yo9thzXL43o0MJGoJA=;
 b=gyoTKSP20pa2spgem9ZrTrmhKk4OWrY8bFfuoViSIBuwC+TbwHoRkAsUAgaJi1ejJl
 DoQfuOVqXlneIGF5trRTQOJNjJePxj9VVmO1Fu+B/hwt82YfoMhTODO76YsMDQlZgPrq
 u2GOurKmJVi8qWhAjARoKUbnbFV6WGPELNZncO5id+E3iaadWmNI+JjVbiCJBhhbOZXx
 WEK4BaRToCRRrB0/466MBRrMHV4f+KmOaICZ8qrKy0RFKxZvJysrNrInaV4UEs8TZU7m
 g2FVgUfbqxvzp82cP+p2NMHgdLKdYXYgGkq3d78qTPW4BFZFOvMkIfUiAbfVnbRjdJv5
 nfVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHZBiu9im2naVMoTTeqHdaetArxULp296o2E5jyp/cnVpOqn5zpeIpSIqGHFm3U1dfaKYCTiOB8Emc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHfql01fOkH9DYBE86qK2Li54AVu2K3wYnoCduWtkqGIndQMVfp
 3grpil9iTLYrrPptQG/FbAbBPY6i3BqFxAtagTELMlI15PVqU8+4KRAnPloKQDwJ/+ZImrG6MWR
 xSqUkJVdwaQZ3lSQcxlMTjXajb5++duQ=
X-Gm-Gg: AZFdTZdkXIOcayGqPO4D2Ohp/1dFz5GDEkT2HO+gEbpy0BHHBVsXRl1q9gYHKiKXpQK
 0OcVzAw2beddAxHPeSlYRDFkpIHhUdW6uAKoVAQpPvOT35ap+Xyk2WcoBGN3sWFGsZRBT0BMHoX
 M/SmY04dYhdqX1IPUJIliNpkQEbyAvIefSEzOPPheqhGHMYw+HuuDyKdrxg4dM1gm36hHM1xLi8
 ox71rRCWM60ieljpMUsX2IBdJfQ5GdQSO353zrPXsQ6K4VNBceTETnA4Zy6+lJh499dZXgqlrcY
 tA6cSic5wsxfuhpg2P9FEmzBoy+VgIdmHnHXM64dXuq3PouKIsHp9C+Zd9udOzwdlugijdGTfFw
 TKsnYyBpy+hdBQhtTL+5cXE55JEzGGicAmgEK06aJhaSiA+ICcsecTUVTwPwkkgptXQCaEOGP14
 mgyGjbE/MaYmv78DoSCQU=
X-Received: by 2002:a05:6830:2705:b0:863:43a6:244d with SMTP id
 46e09a7af769-866304f1d28mr2362116a34.5.1797557493230; Thu, 17 Dec 2026
 17:31:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208095822.2975972-1-wirsbf@gmail.com>
 <179748700107.117346.8557648641275144343@gmail.com>
In-Reply-To: <179748700107.117346.8557648641275144343@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Fri, 18 Dec 2026 09:31:16 +0800
X-Gm-Features: Aa3M54pJy41HY0w2Sn0WCqEBaIPtusvDez1dhiXQzNqtsN3uDKVgRI_Gk08blj4
Message-ID: <CAKGbVbv8DvwFa4nw+B81sXRfYuYz9HDCSxsTE4nrwyt98NdLHQ@mail.gmail.com>
Subject: Re: [PATCH] drm/lima: serialize heap buffer expansion with bo->lock
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

I didn't receive this patch either. Could you resend it?

On Thu, Dec 17, 2026 at 1:56=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> Hi Qiang,
>
> Gentle ping on this patch. Please let me know if you have any feedback
> or if anything needs to be adjusted.
>
> Thanks,
> Li Sheng
