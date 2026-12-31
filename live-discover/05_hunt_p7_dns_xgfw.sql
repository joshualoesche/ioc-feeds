-- Hunt (Data Lake / xgfw_data): P7 / DarkSword iOS-Infostealer, Domains + Bucket-FQDNs
-- Bestaetigte Spalten. Kein abschliessendes Semikolon. Matcht exakt + als Subdomain.
WITH ioc(indicator) AS (VALUES
    ('boy-excess7jno.org'),
    ('danger0fanzmo7.io'),
    ('drastic5myth9o.net'),
    ('fancyseed53gj2.com'),
    ('filmstrike88xz.com'),
    ('kq7bstractfluid.info'),
    ('legal3djpullij.com'),
    ('po5ntxjjrapidp.org'),
    ('rate4base3xxf3.com'),
    ('spiceperf9ctpxwx.net'),
    ('eavalidaddi2te.net'),
    ('friendt3ibeaugust.net'),
    ('3cmelodybeginy.com'),
    ('pony47couchmso.org'),
    ('flnlwx.cc'),
    ('hudiea.cc'),
    ('feidud.cc'),
    ('chlmbt.cc'),
    ('awake1combine9q.net'),
    ('beef-3jzairport.net'),
    ('earlyopinion9d.net'),
    ('glove2februaryt.com'),
    ('goodone22mexte.com'),
    ('gooseg0rcombine.com'),
    ('have-exotic3zz.net'),
    ('lj0agflagwp0ik.net'),
    ('message-13panic.org'),
    ('p0ovide-designi.net'),
    ('sisterhigh28d0.com'),
    ('connect-issue8l.com'),
    ('rapid-approve5s.net'),
    ('rub9ercradleslab.org'),
    ('2695ce4lgeh-ncrwdrci0.org'),
    ('sfcpeo.cc'),
    ('7ozehoqxp81ktjc-1431517582.cos.ap-guangzhou.myqcloud.com'),
    ('9kqoh1fxnakt5qu-1420397253.cos.ap-singapore.myqcloud.com'),
    ('btg6rgvsux857tm-1431517582.cos.ap-chengdu.myqcloud.com'),
    ('e0lfdbmnguqbk3o-1420397253.cos.ap-hongkong.myqcloud.com'),
    ('editq2l2ej9i11w-1431517582.cos.ap-singapore.myqcloud.com'),
    ('ictjr89aq9i7ymo-1420397253.cos.ap-beijing.myqcloud.com'),
    ('imjaab0mb3lp5sk-1431517582.cos.ap-seoul.myqcloud.com'),
    ('mnqpaf3krwyfmmo-1420397253.cos.ap-seoul.myqcloud.com'),
    ('rdeasaolrqvwigy-1431517582.cos.ap-hongkong.myqcloud.com'),
    ('tgumrnaevbpcd6o-1431517582.cos.ap-beijing.myqcloud.com'),
    ('v3yfpkw6tgqdera-1431517582.cos.ap-shanghai.myqcloud.com'),
    ('zfsemri49wwg7by-1420397253.cos.ap-chengdu.myqcloud.com'),
    ('zmpji4ztkk2sjt8-1420397253.cos.ap-shanghai.myqcloud.com'),
    ('bmmjiw1tatr9cgggfpamzjih00k.oss-ap-northeast-2.aliyuncs.com'),
    ('f5vfk919lbs4mxi31svpbrrtvak.oss-cn-hongkong.aliyuncs.com'),
    ('gwdf1oh3dseittbqmdqsbeoem0i.oss-ap-southeast-1.aliyuncs.com'),
    ('kforf1a5jzevsao1sne8vstqv0.oss-ap-northeast-2.aliyuncs.com'),
    ('phpw7pwknfpfvg37mrage53gnk.oss-cn-hongkong.aliyuncs.com'),
    ('sid2s7xr6i2ciukhxnavuaoy9m.oss-ap-southeast-1.aliyuncs.com'),
    ('bjboibqsdf.s3.eu-south-1.amazonaws.com'),
    ('hiljbyviqo-xrrnvo74t-lzoiqv4m.s3.ap-southeast-1.amazonaws.com'),
    ('mebcztv.s3.us-east-1.amazonaws.com'),
    ('mnbreytv.s3.us-west-2.amazonaws.com'),
    ('qu8vostl17tvqmapyq7-vqmapyq7.s3.ap-east-1.amazonaws.com'),
    ('vwerbqjbwevt.s3.eu-central-1.amazonaws.com')
)
SELECT
    src_ip, user_name, device_name, dns_qname, domain, response_name,
    COUNT(*) AS hits, MIN(timestamp) AS first_seen, MAX(timestamp) AS last_seen
FROM xgfw_data
JOIN ioc
  ON lower(dns_qname)     = ioc.indicator
  OR lower(dns_qname)     LIKE '%.' || ioc.indicator
  OR lower(domain)        = ioc.indicator
  OR lower(domain)        LIKE '%.' || ioc.indicator
  OR lower(response_name) = ioc.indicator
  OR lower(response_name) LIKE '%.' || ioc.indicator
GROUP BY src_ip, user_name, device_name, dns_qname, domain, response_name
ORDER BY last_seen DESC
