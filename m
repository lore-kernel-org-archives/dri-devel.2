Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203EF606A684
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9jJiuye
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 700CE10FC38;
	Tue,  8 Dec 2026 15:44:20 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1DCF10E332
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 15:13:55 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-55d6deecef6so27910141cf.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 07:13:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796570035; cv=none;
 d=google.com; s=arc-20260327;
 b=kE6O3bLTCMCRbnxLaDwXNDODk8pqVNodkUrXYw7tzB0/W/0x8FTJy+EHMnj1ul15eC
 X/LrG5t8FH7wfKbpvG/myDelLjHBKN5w9raxAoPPtamPO2wkF5OGJFRKkWw8CUklqXPb
 q28OOhQJyMQl65xnnIOIL7jFLRZAxOliqJrOfvZtYwnnNV+yoLbAD8ImVWVA78ZyvOEA
 zFglbLnEe6ufGrn+wGtsHDr40zsqzCpXWoYFtEz2LWKa/yM24Knu/R2bxEftlozSp2jP
 pzF1mQ/myIpdoiiZ2b0LQL+oHVTGjg4Zkm4hl64AFzB6bnJqSzg98rGCeFGnjDSF93JA
 VXBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
 fh=HqpRsxkWoxY0dcJ885l3Mo9ii4v/+m0/AEkpCxcfirw=;
 b=VEbwTiguZ9kTJPwcnWfnpHKMhuuGHAANpFlr2mqVpxVfc0zabKwFG1nofJ1fsxqGQ+
 Efts+j4Z5LZ50DyXS/Zehb/i8esuuZO9YGQAL8p57ByQdwS3UIu1flXDXGQC3FbK0j6T
 fJ7bX1JaiqP4V2xfJ8PKCA8VtfMtfTTxMN7uyzi0TkkqaA451JC39pR6ErgZGAIHXkCW
 qU3vttPBQjqOYQkDOhUSH90aJDrnC+O7WlGYuasIxNPuJ0+kdkO56ErZFuSkQbU5+wLA
 Ay0FFmIain7jLc+qbK/rA3l1ryDLGX28pzTrNtbNFrn0+Ia4B1uHkFUXkhn2OAVQiIeB
 H4zQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796570035; x=1797174835; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
 b=k9jJiuyeMiOX+Q4+by8Di9qqA9B3JStymJH7OdoW84/8xMI7LEogdYUhYxOzya1fC1
 8/JqxXLiTsGO3kVNhm/o3ULCIHdc+BOQgMugfj5eZQqg3tFlCqzJWh1/Q1iyfcQtn7gp
 vSuIY18sPYK/coYvj35cgwys+M7zDU77On8ldKC6JUaIEbyXfbPHq+zVls7AR1U4DIH1
 EHAQDcfi4fVNIH1XJgKsAeBqnK3rMX1PU4NlaLSn4k7utp70DZme4Go0AV64QyGCacOu
 qNWlV/PZ4dc0cr+r92EVBGzoOz84NNcj4vdhj8wXWwSNeTmZtbMFGx0aAmpyPaOeGE6f
 Nqiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796570035; x=1797174835;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
 b=WH/+hrziiwwGw/WO2xHvdRpCmAwNqUvwi9elaUCoLQffp0DyYbSZh36R75s6g0kJjQ
 MBQPl5/xpH6uZ5HOGuTJIxubh7tzNifE73ZR2XppM7vGbZmYkSTYCbqUkel+sHvyDUC2
 c8NZzLvx6T/DQANlWlrN4eoxMcHEyFs+gaPRAHq+o6rKfGoE5kB2naJf+yf4XFnrNJdU
 I1TX/cxhKu/wpn5+T2LcR+il9bE2SXBaQ3lEMT4DzFY6O4oZ3nNMUI1UXSj9BJD7JP2X
 3Luihxh8wl4WxXRCHHhM1XJ9/rDJg3hUTrCNvnivRCzF3JB/CcP/KsyO9ya837B3kWHV
 W13Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF6mOJYW12uIIo5tau9aiQd7QX2WbuOpbLjrQUmUF8C71mElqOLaKqKZBNq2aWxAnF4Ttu/ejrQoEM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+PciyELowYBGhtaxnApwSV3J/J7Q4OVll9AjZLm+VHx6sB6fgo
 RnjfBzJn9o5n7ITZwV2Ztz8EEtwuEQRY84PHneZqtuV+3e9vs/DLWBxTRSKKMVvAbvjmEQrkACz
 5njs5Nt2wLkUEp1xPfu4e9UOXalogzWQ=
X-Gm-Gg: AZFdTZdLIB7yqiYVpN4FT9kILyRhfRWOq6T4W/n3FZGrS+VvaSa3Bm1cJcuk+RwLjUW
 eqSGHd3TssF4bFg1AwKjxv/Kl3zJ+nX7qvwnE6ZvNg9JX9plSqTyqpAKky1dTvCLWDiHnx2n6mk
 Nr9fD1ldhT7THiw1TiWHx9HXXCOEllRfZ3j3AjtNSXz5WPLByLCdwfj51/ud4c+ELmRsByXItt/
 98uZpnu0DrtP5r2z3Ff6PPFiq4PBXUU+qW5S0wwNpZ4kYxJLCb4A6cQqxgfz2jcUFk/0FlVizOx
 ytMJSpVsprIRaBMFRpNOtoQ56lCH762vSxZH4wECc0f9N8VEcS+1J8EpyE/dlnM2jcyBLLGMdPL
 I18tSwo3vFpBP7UbEZP8Mjz9G1GzkUw6FdbYn06jRC8VGkTIs2SdU+dABUU0gVP9UPoLXRdovNP
 rgkqwnfgiQt9DhOAixIg==
X-Received: by 2002:a05:622a:5e0c:b0:533:972d:ff91 with SMTP id
 d75a77b69052e-55e3895bf9emr113567881cf.26.1796570034554; Sun, 06 Dec 2026
 07:13:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: ukw2d <kromerx@gmail.com>
Date: Sun, 6 Dec 2026 18:13:43 +0300
X-Gm-Features: Aa3M54oYmKV12ZkKTBR-4FxY1wUHTsbvLfUWhq6rnsmUeYFio1z8WHkrrqL-ULY
Message-ID: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
To: talesam@gmail.com
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com, 
 rodrigo.vivi@intel.com, daniele.ceraolospurio@intel.com, 
 jani.nikula@intel.com, julia.filipchuk@intel.com, stuart.summers@intel.com, 
 Navon John Lukose <navonjohnlukose@gmail.com>, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, regressions@lists.linux.dev, 
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,LOTS_OF_MONEY,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tales,

This patch makes every s2idle resume on my Arrow Lake laptop (Arc Pro
130T/140T, 8086:7d51, GuC 70.53.0) about 2.1 s slower. The time is
spent in xe_guc_ads_populate() for the media GT, which per the
function_graph tracer takes ~2.08 s on each resume:

  $ 2075722 us } /* xe_guc_ads_populate [xe] */
  $ 2096977 us } /* xe_guc_upload [xe] */
  $ 2145782 us } /* xe_gt_resume [xe] */

None of the functions it calls takes 50 ms or more, so it looks like the
memset/fill of the ADS through the new uncached CPU mapping, not a wait
on the hardware.

xe pci_pm_resume, vanilla kernels, 3 resumes each:

  v7.3 311-314 ms
  v7.3.7 2420-2432 ms
  v7.3.7 + revert c760e6b0cb7c 315-325 ms

The stable backport (c760e6b0cb7c) is in 7.3.y since v7.3.4, so stable
users see this too.

Your commit message says a CPU-WC mapping was equally effective against
the stale G2H reads. That might avoid the slow ADS writes. I'm happy to
test patches on this machine.

Details, logs and trace:
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

#regzbot introduced: d5b0bf3f37f1
#regzbot title: drm/xe: s2idle resume ~2.1 s slower on ARL since
Wa_22016122933 (uncached ADS)
#regzbot link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

Thanks, Vlad
