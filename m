Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E85E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GAxHfIEc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B250E1130F2;
	Thu, 17 Dec 2026 14:25:52 +0000 (UTC)
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63AB9113108
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:25:45 +0000 (UTC)
Received: by mail-dl1-f42.google.com with SMTP id
 a92af1059eb24-1b5ffcf160dso615194c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:25:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797517545; cv=none;
 d=google.com; s=arc-20260327;
 b=jHHtq18+QsEXPyEkIekdcw1j6UJpPbTFbNQeKqkpp/jyIqLMxeS5mlG5YlNQMeHLjs
 J5GW5RmzxPT0AS1Cuy+eSIaa0RS1AIG80bEZcGmU4s60n4YnFZBpBvOzzLzFabAeyloU
 RZpt9HvO+pBqrKbspr+XwMrrL2fJ+2aYrZkF1+/Ovp7DgL/UXrtmVoaPwHSm9BRd0gbR
 BdTHWl9ZmNSX/LVzFaUo/vRSkL4A96QOkfex/nbn3mHrxYa40iE28ZRPqOnkBx5B/2nY
 ikYMiyxFwl4zhi4t+cIEpMsTJ1P23hMvNbG71P0T8nZilxjQoy6GlnLN500IibQ1Jh2A
 Ti/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
 fh=z6j/4olSy8wyAJrecL99Vk77t9HrUh/oc/ElDsXp99c=;
 b=AwSk+FPwvDuFC5ObqlJRQQWVM/IdpoFYpyjKynaJd3nTqoXL2MASJLR1pTkVHIdS19
 C4GT3gGad/QX0mC5XrsPN2bywTrG8r83S1Hq6OljUr9HShe55XsoNiAw8f4fINdT61Qz
 NfZrpH/izATJnWcB9yQl7k5uOY7WUE4kZoeeoClLp76BRxeU+u0Q6/La+pbwsYHtNV6B
 eXCd2FlG6ozc+gJgGE4hwyFw3BWTxMFPVH2Ob7RiqpHobdr7HlYkVW1bSwLQqODfGp9f
 HXvzakTv2oI9kLpiL8BtkzLYIPomD7DzMW0GYIzDupewwhahWKsttVMJcMWzMSviDodV
 2qog==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797517545; x=1798122345;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
 b=GAxHfIEcSDYZ2PvEtVes41JEDTZndy1cnJvxBTK5NiP+LmP92+wO1RC4xHUuBbGDdo
 roPuy1XgsrlXEMK7W+pC6RPkIRgJUZR70uWP2zk6LvaVp/SGC+trLLw1O/KJN3oj77eU
 luHqTLdNnsDjipAXvcE4F/Rz5z353NxIwMQwlynFHqNSnKjTnbAcApwhd41IOBA2KQWw
 4/D9XkF3C51d/1GFmhJgwhQVw9167Gc7VBPvyclaOFwv6Gq0rZM3P+4JUG3c9cK7Dcfr
 ocIUZHXNHDRgy7WOmtxMEaoO/F/8mZaNp/pf2ZD0iZCK88levVPVcXI9sOmlDWnojrZM
 Q+8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797517545; x=1798122345;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
 b=rFZp6pIIIRjHGkNyc7o44N8HCHVAIMe42yG9unJojJAeYs54faVfKQwEsqyPCheotM
 GMULu2dRM3FoOEkrV/XYdVSt+srVFl0tXlgtGWT27YTvtgMbeXsUKLW7m4ofZUtUtk/Z
 5SXxvTXyPq67RYkpXXYnR82OU6LH9zdfHkBGwtN/y4zvQqLn7F1lN7mHFV1sasYTdskB
 nu+H6ZRxVdi54yiT4jT95sg81A4Xv7TxMvuR64vxhU4rn8QppdJGcRgMk38ikTmBrRdR
 k6PvzdxhEhxlGZm54H581/ngxZOA1Tuac07545+fGaJbsJQPHXtwEKRDoH5CxM0HrJGT
 +cpA==
X-Forwarded-Encrypted: i=1;
 AL+hErEOyIKqdy4DUSJDaCrVqRoxXWy2GA+W2wlyzzutzHJE5OkdSC4xjuSA5Lnx/aWUaGs+sOIsdzyb67U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFMcU9o9h+TTwoW1nY29BJO3QpH051pThVNHRLxSA6PmbLxxWk1
 5NDItVarKWl5wt8BkymdtHdI3ryCUkV0y4Xt33deFZ1e4PhFZHZOgB2T8A2S1XJeJxLvwqM916l
 ywOTzGfYEXO5Ys+841hmGfZieKrJgmjvTMyllsEAW
X-Gm-Gg: AZFdTZfgpsOivyl6zBWX5Y+9HuAKo2zFKNAGur3Rz0rEoEwty9x3t1vKdW8nfjXIbh0
 l4bzFXwcj7//DFkWF4YQQ04yRFD5hRUHQypqML5xazorORnNu94QuOZdhJrikwWhrAqILchnx9r
 q/BfzNjXtQp7tHxpcuRh70w6A44WdbuYog0gsdkniiQ7yper00my93ywlXYcmUrREkpYeuyRks1
 3LE0F/ubCPnSrffhh3akENI+f00LeZaS9m/VYcNo6wYl+6tLSXNZZYEw1apPmbEMdFQV8Ie1BzL
 O+XkD5IyP91yiLcSQKC/Ozh7pRYnzc75+qMHOiW/OXo7IQ25ctvYpRZTIKfHqJiKfywr8029uJt
 vZvq68LkqJttjGJQMrrD+fTi3wzss0gTvdQCecbFZma3by6s2r09NlC1KSqJEyS4GlWYZAJg0ZU
 00CUAWisoQV3xq
X-Received: by 2002:a05:7022:b191:10b0:1b7:7abc:76f9 with SMTP id
 a92af1059eb24-1bc0a6fae60mr1833215c88.12.1797517543679; Thu, 17 Dec 2026
 06:25:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-9-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-9-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 17 Dec 2026 15:25:06 +0100
X-Gm-Features: Aa3M54pbsQdKuwk18uYxzwEA1gF6uoSJocRHjFsJi9VNRXSv1DWzjVuap3rShwE
Message-ID: <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>
Subject: Re: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>,
 Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
 Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 
 kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
 kernel-team@cloudflare.com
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Matt Fleming <mfleming@cloudflare.com>
>
> All callers now use stack_depot_fetch_into(), stack_depot_print() or
> stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
> depot storage, which leaks how frames are stored internally by
> stackdepot. This will be undesirable when compressed frame support
> lands in a later patch.

The stackdepot changes look good to me.

>
> Add a KUnit test that stack_depot_snprint() output and return value
> match stack_trace_snprint(), including truncation.

Sashiko's finding below makes sense, please consider fixing it.

>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>


With that KUnit fix:

Reviewed-by: Alexander Potapenko <glider@google.com>
