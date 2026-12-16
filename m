Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44050606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tsvU1vhj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA23C1127B9;
	Wed, 16 Dec 2026 11:39:24 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E4151127B9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:39:19 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1541154f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797421158;
 x=1798025958; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=da3raA/JKqDzWHibp2W+z+C9KNo1TOo8z9Ddgt+qaHo=;
 b=tsvU1vhjIDORlFcxDArh0d3og9grxX5ExH745q5sY9agyiDAHyyZWk9Lp59szaE4tW
 OEUMMLGnZAUxw6XfRuST2Ks/uCa6CohD+nzd8uZNFq2B1adudRTBZq7BCofPWiPc6O4j
 3miL80QTpNZ5WjZ/F5xYaVfasckW1axk61A6fAZn+yx72QsqoI65DUOsLJeMGMS4m4Np
 t3LFE1KLXDKhVAzUyz4u4I+N6e9x4HqyDyV9hd4MzsrUtp2JL1qS+FDJdR1BejF1k3uh
 RZNWBYYR6Zl2frIY4Gk4MEAk836uF2YjZM3Ol3WvP0fhnyTZoIDjD0K4wr7w2PnXUx52
 XS3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797421158; x=1798025958;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=da3raA/JKqDzWHibp2W+z+C9KNo1TOo8z9Ddgt+qaHo=;
 b=hXD2lbfXD8C//UnAW0Rhc/ffMnZNhazHxe6gDccuBfzIywuEeyEi0bl9sl52WhGJqb
 3M1Ujsm8WtYbDdom+7KDNnHBDpLOtt3fyK2ZzjN5loc+MXNWVAWSmu+bqhRbljVE0dTz
 VVZdOqy1E4XoV+bCSDi85z12hTmN4IaXUwaIKSz9bnT33jWoKm3A16C6+ezjLXber3Gh
 cM3EmgCmD4lAK+VBkhdL5rkRVkKNe+Sc95HCN9KkA2EAYluUC2FfM6pnxop0nMxjOn9o
 WmQQY4w6EzwEA8TOZigXCiffQm7ff5ARqsU4kt1hXz8Y1T0ZvC+dX+Yr3JZCdm2NeA6T
 0+2A==
X-Forwarded-Encrypted: i=1;
 AL+hErGW8g/AYJd+GpkVZoo8Vu+gfPmRAC8qLXszStJ7+nUP8zdAG43Vzea9JJI8j8V1RRjwDUH58BaL/WM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEYO2LAT8S8WlihlfgzPyyuPlgf1btVj1zmMYkigTmGfIo7Zqdm
 5EOPpK/ka9Ws+/ew5NqeTAK2ItvijswFgLoEPBhBmjYjWEEqNYSJVg7zdkEugoh9BQY=
X-Gm-Gg: AZFdTZch9TCaAMhqpAJxbckdy1yfMNnPJScD2zmOShjcn2LyDDupPNTIRRjtKuH6RVF
 XoZsgd6OFmCtmk/UuNyEslWEvB1Vg3bduir29incWka/mYVg1Gh1c0b9eYxpPkViS6WICODTXH2
 4G93YrFKSJVemLdZ9vfxVke3KZycOLD5ft+pAg3SCBwpnuYkgNN+yF8uT9L8vLqSUGcE19TH7GM
 l/vCp77TN+YFeM1cW4aRTwioKecXdFRjzFcVJBciA7LuRdZ4geGCACpBfglB4j+Bd2jU86APJAz
 YtwJvvRQDkt8tt9Ah8s9MILZsHfzZUfcoVuDCB7VFHmZhvbRJDYNpYUIF9ijDtXBNUN8G8Z1mOf
 WeFTfhNDxGIqKhL0BN6+PMBll3aYUyYBiuA/VpUIEarMCY57O8zzLcQmIA7iGkigrpz6YcmEhQa
 CG5W1F8uCC6mYStNKI7Mx3NPLHA/iMWV9oXbTLyxUXN9C0KGk8TdfGou63KSb0j3hfCcuNq330V
 KeKF+HbrbtDLdp9wCj4GZR4DeJJglbprl8Gfz3mm3suYoKw1gP8Lu+nJ1G0s6EHAHctwvrOC+m+
 VtYVRUC1LN2TpuzcsQZKkqn5WXVzcZKFokSEqNrwYnSDIQIo/ZzOpUixfw==
X-Received: by 2002:a05:6000:184b:b0:4b7:66fb:b092 with SMTP id
 ffacd0b85a97d-4ea7fc2cb7dmr3646417f8f.48.1797421157519; 
 Wed, 16 Dec 2026 03:39:17 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5cad0e11sm5343092f8f.56.2026.12.16.03.39.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:39:16 -0800 (PST)
Date: Wed, 16 Dec 2026 11:39:16 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Marco Elver <elver@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
 Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
 Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
 Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>,
 linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
 dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
Subject: Re: [PATCH v5 04/10] kmsan: use stack_depot_fetch_into() for origin
 reports
Message-ID: <ayJ4P0vAxhms1wF8@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-5-matt@readmodwrite.com>
 <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:16:19PM +0100, Alexander Potapenko wrote:
> >
> > Update test_stackdepot_roundtrip() to use caller-owned storage while
> > retaining its frame-count and kmsan_check_memory() checks. This verifies
> > that the copy-out API returns initialized entries to instrumented callers.
> >
> > Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> > [mfleming: reworded for compressed frames]
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>
> 
> 
> > -void kmsan_print_origin(depot_stack_handle_t origin)
> > +static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
> > +                                       unsigned long *entries)
> 
> Would it make sense to explicitly pass the number of entries here?

Yep, that's a good idea.
